import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/core/core.dart';

/// Simplified Friends Service that uses only the friend_invites table
class FriendsService {
  static final _supabase = Supabase.instance.client;
  static const String _friendInvitesTableName = 'friend_invites';
  static const String _friendsTableName = 'friends';
  static const String _profilesTableName = 'profiles';

  /// Send a friend request to another user
  static Future<bool> sendFriendRequest(String invitedUserId) async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        AppLogger.warning('User not authenticated');
        return false;
      }

      final inviterUserId = currentUser.id;

      // Don't allow self-requests
      if (inviterUserId == invitedUserId) {
        AppLogger.warning('Cannot send friend request to yourself');
        return false;
      }

      // Check if request already exists
      final existingRequest =
          await _supabase
              .from(_friendInvitesTableName)
              .select()
              .eq('inviter_id', inviterUserId)
              .eq('invited_id', invitedUserId)
              .eq('status', 'pending')
              .maybeSingle();

      if (existingRequest != null) {
        AppLogger.info('Friend request already exists');
        return false;
      }

      // Create the friend request
      final insertData = {
        'inviter_id': inviterUserId,
        'invited_id': invitedUserId,
        'status': 'pending',
      };

      await _supabase
          .from(_friendInvitesTableName)
          .insert(insertData)
          .select()
          .single();

      AppLogger.info('Friend request sent successfully');
      return true;
    } catch (e) {
      AppLogger.error('Failed to send friend request: $e');
      return false;
    }
  }

  /// Send friend request by email address
  static Future<bool> sendFriendRequestByEmail(String email) async {
    try {
      // Get user ID from email
      final response =
          await _supabase
              .from(_profilesTableName)
              .select('user_id')
              .eq('email', email.toLowerCase())
              .maybeSingle();

      if (response == null) {
        AppLogger.warning('User not found for email: $email');
        return false;
      }

      final invitedUserId = response['user_id'] as String;
      return await sendFriendRequest(invitedUserId);
    } catch (e) {
      AppLogger.error('Failed to send friend request by email: $e');
      return false;
    }
  }

  /// Get pending friend requests for current user
  static Future<List<Map<String, dynamic>>> getFriendRequests() async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        AppLogger.warning('User not authenticated');
        return [];
      }

      // Get incoming friend requests (where current user is invited)
      final incomingRequests = await _supabase
          .from(_friendInvitesTableName)
          .select('id, inviter_id, invited_id, status')
          .eq('invited_id', currentUser.id)
          .eq('status', 'pending');

      if (incomingRequests.isEmpty) {
        return [];
      }

      // Get profiles for the inviters
      final inviterIds =
          incomingRequests.map((invite) => invite['inviter_id']).toList();
      final profiles = await _supabase
          .from(_profilesTableName)
          .select(
            'user_id, first_name, last_name, username, bio, occupation, cities, emojis, phone, email',
          )
          .inFilter('user_id', inviterIds);

      // Combine the data
      final result = <Map<String, dynamic>>[];
      for (final invite in incomingRequests) {
        final profile = profiles.firstWhere(
          (p) => p['user_id'] == invite['inviter_id'],
          orElse: () => <String, dynamic>{},
        );

        if (profile.isNotEmpty) {
          result.add({
            'id': invite['id'],
            'inviter_id': invite['inviter_id'],
            'invited_id': invite['invited_id'],
            'status': invite['status'],
            'profiles': profile,
          });
        } else {
          AppLogger.warning(
            'No profile found for inviter: ${invite['inviter_id']}',
          );
        }
      }

      return result;
    } catch (e) {
      AppLogger.error('Failed to get friend requests: $e');
      return [];
    }
  }

  /// Accept a friend request
  static Future<bool> acceptFriendRequest(String inviterId) async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        AppLogger.warning('User not authenticated');
        return false;
      }

      final currentUserId = currentUser.id;

      // Update the invite status to accepted
      await _supabase
          .from(_friendInvitesTableName)
          .update({'status': 'accepted'})
          .eq('inviter_id', inviterId)
          .eq('invited_id', currentUserId)
          .eq('status', 'pending');

      // Add mutual friendship
      final now = DateTime.now().toIso8601String();
      await _supabase.from(_friendsTableName).insert([
        {'user_id': currentUserId, 'friend_id': inviterId, 'created_at': now},
        {'user_id': inviterId, 'friend_id': currentUserId, 'created_at': now},
      ]);

      // Update cached friend counts in profiles table for both users
      await _updateCachedFriendCounts([currentUserId, inviterId]);

      AppLogger.info('Friend request accepted');
      return true;
    } catch (e) {
      AppLogger.error('Failed to accept friend request: $e');
      return false;
    }
  }

  /// Reject a friend request
  static Future<bool> rejectFriendRequest(String inviterId) async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        AppLogger.warning('User not authenticated');
        return false;
      }

      // Update the invite status to rejected
      await _supabase
          .from(_friendInvitesTableName)
          .update({'status': 'rejected'})
          .eq('inviter_id', inviterId)
          .eq('invited_id', currentUser.id)
          .eq('status', 'pending');

      AppLogger.info('Friend request rejected');
      return true;
    } catch (e) {
      AppLogger.error('Failed to reject friend request: $e');
      return false;
    }
  }

  /// Get current user's friends list
  static Future<List<Map<String, dynamic>>> getUserFriends() async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        AppLogger.warning('User not authenticated');
        return [];
      }

      AppLogger.info('Fetching friends for user: ${currentUser.id}');

      // Get friend IDs from friends table
      final friendships = await _supabase
          .from(_friendsTableName)
          .select('friend_id, created_at')
          .eq('user_id', currentUser.id)
          .order('created_at', ascending: false);

      AppLogger.info('Found ${friendships.length} friendships');

      if (friendships.isEmpty) {
        return [];
      }

      // Get profiles for friends - include ALL fields needed by UI
      final friendIds = friendships.map((f) => f['friend_id']).toList();
      final profiles = await _supabase
          .from(_profilesTableName)
          .select(
            'user_id, first_name, last_name, username, bio, occupation, cities, emojis, phone, email',
          )
          .inFilter('user_id', friendIds);

      AppLogger.info('Fetched ${profiles.length} friend profiles');

      // Combine the data
      final result = <Map<String, dynamic>>[];
      for (final friendship in friendships) {
        final profile = profiles.firstWhere(
          (p) => p['user_id'] == friendship['friend_id'],
          orElse: () => <String, dynamic>{},
        );

        if (profile.isNotEmpty) {
          result.add({
            'friend_id': friendship['friend_id'],
            'created_at': friendship['created_at'],
            'profiles': profile,
          });
        }
      }

      AppLogger.info('Successfully processed ${result.length} friends');
      return result;
    } catch (e) {
      AppLogger.error('Failed to get user friends: $e');
      return [];
    }
  }

  /// Get friends for a specific user
  static Future<List<Map<String, dynamic>>> getFriendsForUser(
    String userId,
  ) async {
    try {
      AppLogger.info('Fetching friends for user: $userId');

      // Get friend IDs from friends table
      final friendships = await _supabase
          .from(_friendsTableName)
          .select('friend_id, created_at')
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      AppLogger.info(
        'Found ${friendships.length} friendships for user: $userId',
      );

      if (friendships.isEmpty) {
        return [];
      }

      // Get profiles for friends - include ALL fields needed by UI
      final friendIds = friendships.map((f) => f['friend_id']).toList();
      final profiles = await _supabase
          .from(_profilesTableName)
          .select(
            'user_id, first_name, last_name, username, bio, occupation, cities, emojis, phone, email',
          )
          .inFilter('user_id', friendIds);

      AppLogger.info('Fetched ${profiles.length} friend profiles');

      // Combine the data
      final result = <Map<String, dynamic>>[];
      for (final friendship in friendships) {
        final profile = profiles.firstWhere(
          (p) => p['user_id'] == friendship['friend_id'],
          orElse: () => <String, dynamic>{},
        );

        if (profile.isNotEmpty) {
          result.add({
            'friend_id': friendship['friend_id'],
            'created_at': friendship['created_at'],
            'profiles': profile,
          });
        }
      }

      AppLogger.info(
        'Successfully processed ${result.length} friends for user: $userId',
      );
      return result;
    } catch (e) {
      AppLogger.error('Failed to get friends for user: $e');
      return [];
    }
  }

  /// Remove a friend
  static Future<bool> removeFriend(String friendId) async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        AppLogger.warning('User not authenticated');
        return false;
      }

      final currentUserId = currentUser.id;

      // Remove both directions of the friendship
      await _supabase
          .from(_friendsTableName)
          .delete()
          .or(
            'and(user_id.eq.$currentUserId,friend_id.eq.$friendId),'
            'and(user_id.eq.$friendId,friend_id.eq.$currentUserId)',
          );

      // Update cached friend counts in profiles table for both users
      await _updateCachedFriendCounts([currentUserId, friendId]);

      AppLogger.info('Friend removed successfully');
      return true;
    } catch (e) {
      AppLogger.error('Failed to remove friend: $e');
      return false;
    }
  }

  /// Get friends count for current user
  static Future<int> getFriendsCount() async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) return 0;

      final response = await _supabase
          .from(_friendsTableName)
          .select('id')
          .eq('user_id', currentUser.id);

      return response.length;
    } catch (e) {
      AppLogger.error('Failed to get friends count: $e');
      return 0;
    }
  }

  /// Get friends count for a specific user (uses cached count from profiles)
  static Future<int> getFriendsCountForUser(String userId) async {
    try {
      // For other users, always use cached count from profiles table
      final profile = await _supabase
          .from(_profilesTableName)
          .select('friends')
          .eq('user_id', userId)
          .maybeSingle();
      
      final cachedCount = profile != null ? profile['friends'] as int? ?? 0 : 0;
      AppLogger.info('Cached friends count for user_id $userId: $cachedCount');
      return cachedCount;
    } catch (e) {
      AppLogger.error('Failed to get friends count for user: $e');
      return 0;
    }
  }

  /// Get actual friends count from friends table for a specific user (bypasses cache)
  static Future<int> _getActualFriendsCountForUser(String userId) async {
    try {
      final response = await _supabase
          .from(_friendsTableName)
          .select('id')
          .eq('user_id', userId);

      final count = response.length;
      AppLogger.info('Actual friends count for user_id $userId: $count');
      return count;
    } catch (e) {
      AppLogger.error('Failed to get actual friends count for user: $e');
      return 0;
    }
  }

  /// Get reports count for a specific user
  static Future<int> getReportsCountForUser(String userId) async {
    try {
      final response =
          await _supabase
              .from(_profilesTableName)
              .select('reports')
              .eq('user_id', userId)
              .maybeSingle();

      if (response != null) {
        return response['reports'] as int? ?? 0;
      }
      return 0;
    } catch (e) {
      AppLogger.error('Failed to get reports count for user: $e');
      return 0;
    }
  }

  /// Update cached friend counts in profiles table for given user IDs
  static Future<void> _updateCachedFriendCounts(List<String> userIds) async {
    try {
      for (final userId in userIds) {
        // Get current friend count from friends table (bypass cache)
        final currentCount = await _getActualFriendsCountForUser(userId);

        // Update the cached count in profiles table
        await _supabase
            .from(_profilesTableName)
            .update({'friends': currentCount})
            .eq('user_id', userId);

        AppLogger.info(
          'Updated cached friend count for user $userId: $currentCount',
        );
      }
    } catch (e) {
      AppLogger.error('Failed to update cached friend counts: $e');
      // Don't throw error as this is a cache update - the main operation should still succeed
    }
  }

  /// Sync all users' friend counts in profiles table with actual friends table
  /// This is a maintenance function to fix any discrepancies
  static Future<void> syncAllFriendCounts() async {
    try {
      AppLogger.info('Starting full friend count sync...');

      // Get all users who have friends
      final friendsData = await _supabase
          .from(_friendsTableName)
          .select('user_id');

      // Group by user_id and count
      final Map<String, int> friendCounts = {};
      for (final friendship in friendsData) {
        final userId = friendship['user_id'] as String;
        friendCounts[userId] = (friendCounts[userId] ?? 0) + 1;
      }

      AppLogger.info('Found ${friendCounts.length} users with friends');

      // Update profiles table with actual counts
      for (final entry in friendCounts.entries) {
        await _supabase
            .from(_profilesTableName)
            .update({'friends': entry.value})
            .eq('user_id', entry.key);
      }

      // Set friend count to 0 for users with no friends
      await _supabase
          .from(_profilesTableName)
          .update({'friends': 0})
          .not('user_id', 'in', '(${friendCounts.keys.join(',')})');

      AppLogger.success('Friend count sync completed successfully');
    } catch (e) {
      AppLogger.error('Failed to sync friend counts: $e');
      throw Exception('Friend count sync failed: $e');
    }
  }

  /// Get friend request status between two users
  /// Returns: {'status': 'none'/'sent'/'received', 'inviter_id': String?, 'invite_id': String?}
  static Future<Map<String, dynamic>> getFriendRequestStatus(
    String currentUserId,
    String otherUserId,
  ) async {
    try {
      AppLogger.info(
        'Checking friend request status between $currentUserId and $otherUserId',
      );

      // Check if current user sent a request to other user
      final sentRequest =
          await _supabase
              .from(_friendInvitesTableName)
              .select('id, inviter_id, invited_id, status')
              .eq('inviter_id', currentUserId)
              .eq('invited_id', otherUserId)
              .eq('status', 'pending')
              .maybeSingle();

      if (sentRequest != null) {
        AppLogger.info('Found sent friend request');
        return {
          'status': 'sent',
          'inviter_id': sentRequest['inviter_id'],
          'invite_id': sentRequest['id'],
        };
      }

      // Check if other user sent a request to current user
      final receivedRequest =
          await _supabase
              .from(_friendInvitesTableName)
              .select('id, inviter_id, invited_id, status')
              .eq('inviter_id', otherUserId)
              .eq('invited_id', currentUserId)
              .eq('status', 'pending')
              .maybeSingle();

      if (receivedRequest != null) {
        AppLogger.info('Found received friend request');
        return {
          'status': 'received',
          'inviter_id': receivedRequest['inviter_id'],
          'invite_id': receivedRequest['id'],
        };
      }

      AppLogger.info('No pending friend requests found');
      return {'status': 'none', 'inviter_id': null, 'invite_id': null};
    } catch (e) {
      AppLogger.error('Failed to get friend request status: $e');
      return {'status': 'none', 'inviter_id': null, 'invite_id': null};
    }
  }

  /// Decline a friend request (alias for rejectFriendRequest)
  static Future<bool> declineFriendRequest(String inviterId) async {
    return await rejectFriendRequest(inviterId);
  }

  /// Cancel a friend request that the current user sent
  static Future<bool> cancelFriendRequest(String invitedUserId) async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        AppLogger.warning('User not authenticated');
        return false;
      }

      // Delete the pending request
      await _supabase
          .from(_friendInvitesTableName)
          .delete()
          .eq('inviter_id', currentUser.id)
          .eq('invited_id', invitedUserId)
          .eq('status', 'pending');

      AppLogger.info('Friend request cancelled');
      return true;
    } catch (e) {
      AppLogger.error('Failed to cancel friend request: $e');
      return false;
    }
  }

  /// Get friend suggestions for the current user
  static Future<List<Map<String, dynamic>>> getFriendSuggestions({
    int limit = 10,
  }) async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        AppLogger.warning('User not authenticated');
        return [];
      }

      final currentUserId = currentUser.id;
      AppLogger.info('Fetching friend suggestions for user: $currentUserId');

      // Get current user's friends to exclude them
      final currentFriends = await _supabase
          .from(_friendsTableName)
          .select('friend_id')
          .eq('user_id', currentUserId);

      final friendIds =
          currentFriends.map((f) => f['friend_id'] as String).toList();
      friendIds.add(currentUserId); // Exclude self

      // Get ALL friend invites (both sent and received) to exclude them
      final allInvites = await _supabase
          .from(_friendInvitesTableName)
          .select('invited_id, inviter_id, status')
          .or('inviter_id.eq.$currentUserId,invited_id.eq.$currentUserId');

      // Add users with any invite relationship (pending, accepted, or rejected)
      for (final invite in allInvites) {
        final otherUserId =
            invite['inviter_id'] == currentUserId
                ? invite['invited_id']
                : invite['inviter_id'];
        if (!friendIds.contains(otherUserId)) {
          friendIds.add(otherUserId as String);
        }
      }

      AppLogger.info('Excluding ${friendIds.length} users from suggestions (friends + invites)');

      // Get random users excluding friends and all users with invite history
      final suggestions = await _supabase
          .from(_profilesTableName)
          .select(
            'user_id, first_name, last_name, username, bio, occupation, cities, emojis',
          )
          .not('user_id', 'in', '(${friendIds.join(',')})')
          .limit(limit);

      AppLogger.info('Found ${suggestions.length} friend suggestions');
      return suggestions;
    } catch (e) {
      AppLogger.error('Failed to get friend suggestions: $e');
      return [];
    }
  }

  /// Get mutual friends between current user and another user
  static Future<List<Map<String, dynamic>>> getMutualFriends(
    String otherUserId,
  ) async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        AppLogger.warning('User not authenticated');
        return [];
      }

      final currentUserId = currentUser.id;
      AppLogger.info(
        'Finding mutual friends between $currentUserId and $otherUserId',
      );

      // Get current user's friends
      final currentUserFriends = await _supabase
          .from(_friendsTableName)
          .select('friend_id')
          .eq('user_id', currentUserId);

      // Get other user's friends
      final otherUserFriends = await _supabase
          .from(_friendsTableName)
          .select('friend_id')
          .eq('user_id', otherUserId);

      final currentFriendIds =
          currentUserFriends.map((f) => f['friend_id'] as String).toSet();
      final otherFriendIds =
          otherUserFriends.map((f) => f['friend_id'] as String).toSet();

      // Find intersection (mutual friends)
      final mutualFriendIds =
          currentFriendIds.intersection(otherFriendIds).toList();

      if (mutualFriendIds.isEmpty) {
        AppLogger.info('No mutual friends found');
        return [];
      }

      // Get profiles for mutual friends
      final mutualFriends = await _supabase
          .from(_profilesTableName)
          .select(
            'user_id, first_name, last_name, username, bio, occupation, cities, emojis',
          )
          .inFilter('user_id', mutualFriendIds);

      AppLogger.info('Found ${mutualFriends.length} mutual friends');
      return mutualFriends;
    } catch (e) {
      AppLogger.error('Failed to get mutual friends: $e');
      return [];
    }
  }
}
