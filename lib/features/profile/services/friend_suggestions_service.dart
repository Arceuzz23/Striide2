import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:striide_flutter/features/profile/models/profile_model.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:striide_flutter/features/friends/services/friends_service.dart';

/// Model for friend suggestion with additional metadata
class FriendSuggestion {
  final ProfileModel profile;
  final FriendSuggestionType type;
  final int mutualFriendsCount;
  final List<String> mutualFriendNames;

  FriendSuggestion({
    required this.profile,
    required this.type,
    this.mutualFriendsCount = 0,
    this.mutualFriendNames = const [],
  });
}

/// Type of friend suggestion
enum FriendSuggestionType {
  friendOfFriend, // User is a friend of your friends
  fromContacts, // User is in your contacts and signed up
}

class FriendSuggestionsService {
  static final _supabase = Supabase.instance.client;
  static const String _friendsTableName = 'friends';
  static const String _profilesTableName = 'profiles';
  
  // Cache for friend suggestions to avoid repeated calculations
  static final Map<String, List<FriendSuggestion>> _suggestionsCache = {};
  static final Map<String, DateTime> _cacheTimestamps = {};
  static const Duration _cacheValidityDuration = Duration(minutes: 10);

  /// Get friend suggestions for the current user
  static Future<List<FriendSuggestion>> getFriendSuggestions({
    int limit = 10,
  }) async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        AppLogger.warning(
          'User not authenticated, cannot fetch friend suggestions',
        );
        return [];
      }

      final currentUserId = currentUser.id;
      final cacheKey = '${currentUserId}_$limit';
      
      // Check cache first
      if (_suggestionsCache.containsKey(cacheKey) && 
          _cacheTimestamps.containsKey(cacheKey)) {
        final cacheTime = _cacheTimestamps[cacheKey]!;
        if (DateTime.now().difference(cacheTime) < _cacheValidityDuration) {
          AppLogger.info('Using cached friend suggestions for $currentUserId');
          return _suggestionsCache[cacheKey]!;
        }
      }

      // Parallel execution for better performance
      final futures = await Future.wait([
        _getFriendsOfFriends(currentUserId),
        _getContactSuggestions(currentUserId),
      ]);

      final friendsOfFriends = futures[0];
      final contactSuggestions = futures[1];

      // Combine suggestions
      final suggestions = <FriendSuggestion>[];
      suggestions.addAll(friendsOfFriends);
      
      // Add contact suggestions if we need more
      if (suggestions.length < limit) {
        suggestions.addAll(contactSuggestions);
      }

      // Remove duplicates and limit results
      final uniqueSuggestions = _removeDuplicates(suggestions);
      final limitedSuggestions = uniqueSuggestions.take(limit).toList();

      // Cache the results
      _suggestionsCache[cacheKey] = limitedSuggestions;
      _cacheTimestamps[cacheKey] = DateTime.now();

      AppLogger.success(
        'Successfully fetched ${limitedSuggestions.length} friend suggestions',
      );
      return limitedSuggestions;
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get friend suggestions: $e'),
        stackTrace,
        context: 'FriendSuggestionsService.getFriendSuggestions',
      );
      return [];
    }
  }

  /// Get friends of friends (indirect connections)
  static Future<List<FriendSuggestion>> _getFriendsOfFriends(
    String currentUserId,
  ) async {
    try {
      // Get current user's friends (with timeout)
      final userFriends = await _supabase
          .from(_friendsTableName)
          .select('friend_id')
          .eq('user_id', currentUserId)
          .timeout(
            const Duration(seconds: 8),
            onTimeout: () {
              AppLogger.warning('User friends query timed out in _getFriendsOfFriends');
              return <Map<String, dynamic>>[];
            },
          );

      if (userFriends.isEmpty) {
        AppLogger.info('User has no friends, skipping friends of friends');
        return [];
      }

      final friendIds =
          userFriends.map((f) => f['friend_id'] as String).toList();

      // Get friends of each friend (with timeout)
      final friendsOfFriends = await _supabase
          .from(_friendsTableName)
          .select('user_id, friend_id')
          .inFilter('user_id', friendIds)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              AppLogger.warning('Friends of friends query timed out');
              return <Map<String, dynamic>>[];
            },
          );

      // Get ALL friend invites (both sent and received) to exclude them (with timeout)
      final allInvites = await _supabase
          .from('friend_invites')
          .select('invited_id, inviter_id, status')
          .or('inviter_id.eq.$currentUserId,invited_id.eq.$currentUserId')
          .timeout(
            const Duration(seconds: 8),
            onTimeout: () {
              AppLogger.warning('Friend invites query timed out in _getFriendsOfFriends');
              return <Map<String, dynamic>>[];
            },
          );

      // Create excluded user IDs set (friends + users with invite history)
      final excludedUserIds = Set<String>.from(friendIds);
      excludedUserIds.add(currentUserId); // Exclude self
      for (final invite in allInvites) {
        final otherUserId =
            invite['inviter_id'] == currentUserId
                ? invite['invited_id']
                : invite['inviter_id'];
        excludedUserIds.add(otherUserId as String);
      }

      // Extract potential friend IDs (excluding current user, existing friends, and users with invite history)
      final potentialFriendIds = <String>{};
      final friendConnectionMap =
          <
            String,
            List<String>
          >{}; // Maps potential friend to their mutual friends

      for (final connection in friendsOfFriends) {
        final potentialFriendId = connection['friend_id'] as String;
        final mutualFriendId = connection['user_id'] as String;

        // Skip if it's in excluded users (current user, friends, or has invite relationship)
        if (excludedUserIds.contains(potentialFriendId)) {
          continue;
        }

        potentialFriendIds.add(potentialFriendId);

        if (!friendConnectionMap.containsKey(potentialFriendId)) {
          friendConnectionMap[potentialFriendId] = [];
        }
        friendConnectionMap[potentialFriendId]!.add(mutualFriendId);
      }

      if (potentialFriendIds.isEmpty) {
        AppLogger.info('No friends of friends found');
        return [];
      }

      // Get profiles for potential friends (with timeout)
      final profiles = await _supabase
          .from(_profilesTableName)
          .select(
            'user_id, first_name, last_name, username, bio, occupation, cities, emojis',
          )
          .inFilter('user_id', potentialFriendIds.toList())
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              AppLogger.warning('Potential friend profiles query timed out');
              return <Map<String, dynamic>>[];
            },
          );

      // Get names of mutual friends for better suggestions (with timeout)
      final mutualFriendProfiles = await _supabase
          .from(_profilesTableName)
          .select('user_id, first_name, last_name')
          .inFilter('user_id', friendIds)
          .timeout(
            const Duration(seconds: 8),
            onTimeout: () {
              AppLogger.warning('Mutual friend profiles query timed out');
              return <Map<String, dynamic>>[];
            },
          );

      final mutualFriendNameMap = <String, String>{};
      for (final profile in mutualFriendProfiles) {
        final name =
            '${profile['first_name'] ?? ''} ${profile['last_name'] ?? ''}'
                .trim();
        if (name.isNotEmpty) {
          mutualFriendNameMap[profile['user_id']] = name;
        }
      }

      // Create suggestions
      final suggestions = <FriendSuggestion>[];
      for (final profileData in profiles) {
        final profile = ProfileModel.fromJson(profileData);
        final mutualFriendIds = friendConnectionMap[profile.id] ?? [];
        final mutualFriendNames =
            mutualFriendIds
                .map((id) => mutualFriendNameMap[id])
                .where((name) => name != null)
                .cast<String>()
                .toList();

        suggestions.add(
          FriendSuggestion(
            profile: profile,
            type: FriendSuggestionType.friendOfFriend,
            mutualFriendsCount: mutualFriendIds.length,
            mutualFriendNames: mutualFriendNames,
          ),
        );
      }

      // Sort by number of mutual friends (descending)
      suggestions.sort(
        (a, b) => b.mutualFriendsCount.compareTo(a.mutualFriendsCount),
      );

      return suggestions;
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get friends of friends: $e'),
        stackTrace,
        context: 'FriendSuggestionsService._getFriendsOfFriends',
      );
      return [];
    }
  }

  /// Get suggestions from contacts who are signed up
  static Future<List<FriendSuggestion>> _getContactSuggestions(
    String currentUserId,
  ) async {
    try {
      // Note: In a real implementation, you might want to store contact permissions
      // and contact data in your database for better performance and reliability
      // For now, we'll try to access contacts but gracefully handle failures

      AppLogger.info('Attempting to get contact suggestions');

      // This is a simplified approach - in production, you might want to:
      // 1. Store contacts with permission in your database
      // 2. Periodically sync contacts in the background
      // 3. Only access contacts when permission is explicitly granted

      final suggestions = <FriendSuggestion>[];

      try {
        // Check if contacts permission is available (with timeout to prevent hanging)
        final permissionStatus = await FlutterContacts.permissions
            .request(PermissionType.readWrite)
            .timeout(
              const Duration(seconds: 5),
              onTimeout: () {
                AppLogger.warning('Contacts permission request timed out');
                return PermissionStatus.denied;
              },
            );
        final hasPermission = permissionStatus == PermissionStatus.granted;

        if (!hasPermission) {
          AppLogger.info(
            'No contacts permission, skipping contact suggestions',
          );
          return suggestions;
        }

        // Get contacts with timeout
        final contacts = await FlutterContacts.getAll(
          properties: {ContactProperty.phone},
        ).timeout(
          const Duration(seconds: 10),
          onTimeout: () {
            AppLogger.warning('Contacts loading timed out');
            return <Contact>[];
          },
        );
        if (contacts.isEmpty) {
          AppLogger.info('No contacts found');
          return suggestions;
        }

        // Extract phone numbers from contacts
        final phoneNumbers = <String>[];
        for (final contact in contacts) {
          for (final phone in contact.phones) {
            String cleanPhone = phone.number.replaceAll(RegExp(r'\D'), '');
            if (cleanPhone.startsWith('91') && cleanPhone.length == 12) {
              cleanPhone = cleanPhone.substring(2);
            }
            if (cleanPhone.length == 10) {
              phoneNumbers.add(cleanPhone);
            }
          }
        }

        if (phoneNumbers.isEmpty) {
          AppLogger.info('No valid phone numbers found in contacts');
          return suggestions;
        }

        // Find users from contacts who are signed up (with timeout)
        final signedUpContacts = await _supabase
            .from(_profilesTableName)
            .select(
              'user_id, first_name, last_name, username, bio, occupation, cities, emojis, phone',
            )
            .inFilter('phone', phoneNumbers)
            .neq('user_id', currentUserId) // Exclude current user
            .timeout(
              const Duration(seconds: 10),
              onTimeout: () {
                AppLogger.warning('Signed up contacts query timed out');
                return <Map<String, dynamic>>[];
              },
            );

        if (signedUpContacts.isEmpty) {
          AppLogger.info('No signed up contacts found');
          return suggestions;
        }

        // Get current user's friends to exclude them (with timeout)
        final userFriends = await _supabase
            .from(_friendsTableName)
            .select('friend_id')
            .eq('user_id', currentUserId)
            .timeout(
              const Duration(seconds: 8),
              onTimeout: () {
                AppLogger.warning('User friends query timed out');
                return <Map<String, dynamic>>[];
              },
            );

        final friendIds =
            userFriends.map((f) => f['friend_id'] as String).toSet();

        // Get ALL friend invites (both sent and received) to exclude them (with timeout)
        final allInvites = await _supabase
            .from('friend_invites')
            .select('invited_id, inviter_id, status')
            .or('inviter_id.eq.$currentUserId,invited_id.eq.$currentUserId')
            .timeout(
              const Duration(seconds: 8),
              onTimeout: () {
                AppLogger.warning('Friend invites query timed out');
                return <Map<String, dynamic>>[];
              },
            );

        // Add users with any invite relationship to excluded set
        final excludedUserIds = Set<String>.from(friendIds);
        for (final invite in allInvites) {
          final otherUserId =
              invite['inviter_id'] == currentUserId
                  ? invite['invited_id']
                  : invite['inviter_id'];
          excludedUserIds.add(otherUserId as String);
        }

        // Create suggestions for non-friend contacts
        for (final contactData in signedUpContacts) {
          final contactUserId = contactData['user_id'] as String;

          // Skip if already friends or has invite relationship
          if (excludedUserIds.contains(contactUserId)) {
            continue;
          }

          final profile = ProfileModel.fromJson(contactData);
          suggestions.add(
            FriendSuggestion(
              profile: profile,
              type: FriendSuggestionType.fromContacts,
              mutualFriendsCount: 0,
              mutualFriendNames: [],
            ),
          );
        }

        AppLogger.success('Found ${suggestions.length} contact suggestions');
      } catch (contactError) {
        AppLogger.warning(
          'Could not access contacts for suggestions: $contactError',
        );
        // Continue without contact suggestions - this is not a critical error
      }

      return suggestions;
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get contact suggestions: $e'),
        stackTrace,
        context: 'FriendSuggestionsService._getContactSuggestions',
      );
      return [];
    }
  }

  /// Remove duplicate suggestions (keeping the one with higher priority)
  static List<FriendSuggestion> _removeDuplicates(
    List<FriendSuggestion> suggestions,
  ) {
    final seen = <String>{};
    final unique = <FriendSuggestion>[];

    // Sort to prioritize friends of friends over contact suggestions
    suggestions.sort((a, b) {
      if (a.type != b.type) {
        return a.type == FriendSuggestionType.friendOfFriend ? -1 : 1;
      }
      return b.mutualFriendsCount.compareTo(a.mutualFriendsCount);
    });

    for (final suggestion in suggestions) {
      if (!seen.contains(suggestion.profile.id)) {
        seen.add(suggestion.profile.id);
        unique.add(suggestion);
      }
    }

    return unique;
  }

  /// Clear suggestions cache (call when friend relationships change)
  static void clearCache([String? userId]) {
    if (userId != null) {
      // Clear cache for specific user
      final keysToRemove = _suggestionsCache.keys.where((key) => key.startsWith(userId)).toList();
      for (final key in keysToRemove) {
        _suggestionsCache.remove(key);
        _cacheTimestamps.remove(key);
      }
    } else {
      // Clear all cache
      _suggestionsCache.clear();
      _cacheTimestamps.clear();
    }
    AppLogger.info('Friend suggestions cache cleared');
  }

  /// Send friend request to a suggested user
  static Future<bool> sendFriendRequest(String targetUserId) async {
    try {
      // Use the existing friend request service
      return await FriendsService.sendFriendRequest(targetUserId);
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to send friend request: $e'),
        stackTrace,
        context: 'FriendSuggestionsService.sendFriendRequest',
      );
      return false;
    }
  }
}
