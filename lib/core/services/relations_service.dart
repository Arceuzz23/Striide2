import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/core/utils/logger.dart';

class RelationsService {
  static final SupabaseClient _supabase = Supabase.instance.client;

  /// Compare two users and get their relationship status
  static Future<Map<String, String>> compareUsers(
    String userAId,
    String userBId,
  ) async {
    try {
      AppLogger.info('Comparing users: $userAId and $userBId');

      // Handle same user case
      if (userAId == userBId) {
        return {'userA_relation': 'Myself', 'userB_relation': 'Myself'};
      }

      // Simple: direct friendship or none
      final areABFriends = await areFriends(userAId, userBId);

      final result = {
        'userA_relation': areABFriends ? 'My friend' : 'No relation',
        'userB_relation': areABFriends ? 'My friend' : 'No relation',
      };

      AppLogger.success('User comparison completed: $result');
      return result;
    } catch (error, stackTrace) {
      AppLogger.exception(
        Exception('Error comparing users: $error'),
        stackTrace,
        context: 'RelationsService.compareUsers',
      );
      return {'userA_relation': 'Unknown', 'userB_relation': 'Unknown'};
    }
  }

  /// Get detailed relationship information between two users
  static Future<Map<String, dynamic>> getDetailedRelationship(
    String userAId,
    String userBId,
  ) async {
    try {
      AppLogger.info(
        'Getting detailed relationship between $userAId and $userBId',
      );

      // Get basic relationship
      final areDirectFriends = await areFriends(userAId, userBId);
      final basicRelation = await compareUsers(userAId, userBId);

      // Calculate mutual friends
      final mutualFriends = await _getMutualFriends(userAId, userBId);

      final result = {
        'basic_relation': basicRelation,
        'mutual_friends_count': mutualFriends.length,
        'mutual_friends': mutualFriends,
        'are_direct_friends': areDirectFriends,
      };

      AppLogger.success('Detailed relationship retrieved with ${mutualFriends.length} mutual friends');
      return result;
    } catch (error, stackTrace) {
      AppLogger.exception(
        Exception('Error getting detailed relationship: $error'),
        stackTrace,
        context: 'RelationsService.getDetailedRelationship',
      );
      return {
        'basic_relation': {
          'userA_relation': 'Unknown',
          'userB_relation': 'Unknown',
        },
        'mutual_friends_count': 0,
        'mutual_friends': <Map<String, dynamic>>[],
        'are_direct_friends': false,
      };
    }
  }

  /// Quick check if two users are friends
  static Future<bool> areFriends(String userAId, String userBId) async {
    try {
      AppLogger.info('Checking if $userAId and $userBId are friends');

      // Simple: check a single canonical direction (userA has userB)
      final response = await _supabase
          .from('friends')
          .select('id')
          .eq('user_id', userAId)
          .eq('friend_id', userBId)
          .maybeSingle();

      // If not found, also check reverse to be safe for legacy rows
      final areFriends = response != null
          ? true
          : (await _supabase
                  .from('friends')
                  .select('id')
                  .eq('user_id', userBId)
                  .eq('friend_id', userAId)
                  .maybeSingle()) !=
              null;
      AppLogger.success('Friendship check result: $areFriends');
      return areFriends;
    } catch (error, stackTrace) {
      AppLogger.exception(
        Exception('Error checking friendship: $error'),
        stackTrace,
        context: 'RelationsService.areFriends',
      );
      return false;
    }
  }

  /// Get display relation for UI
  static Future<String> getDisplayRelation(
    String currentUserId,
    String targetUserId,
  ) async {
    try {
      AppLogger.info(
        'Getting display relation from $currentUserId to $targetUserId',
      );

      // Handle same user case
      if (currentUserId == targetUserId) {
        return 'Myself';
      }

      // Check if they are direct friends
      if (await areFriends(currentUserId, targetUserId)) {
        return 'My friend';
      }

      // Check if target is in current user's friends' circles
      final currentUserFriends = await _getUserFriends(currentUserId);

      for (final friendId in currentUserFriends) {
        final friendOfFriendIds = await _getUserFriends(friendId);
        if (friendOfFriendIds.contains(targetUserId)) {
          final friendProfile = await _getUserProfile(friendId);
          final friendName = _formatUserName(friendProfile);
          return '$friendName\'s circle';
        }
      }

      return 'No relation';
    } catch (error, stackTrace) {
      AppLogger.exception(
        Exception('Error getting display relation: $error'),
        stackTrace,
        context: 'RelationsService.getDisplayRelation',
      );
      return 'Unknown';
    }
  }

  /// Helper method to get user's friend IDs (simple, direct)
  static Future<List<String>> _getUserFriends(String userId) async {
    try {
      final response = await _supabase
          .from('friends')
          .select('friend_id')
          .eq('user_id', userId);

      return List<String>.from(response.map((r) => r['friend_id'] as String));
    } catch (error) {
      AppLogger.error('Error getting user friends: $error');
      return [];
    }
  }

  /// Helper method to get user profile
  static Future<Map<String, dynamic>?> _getUserProfile(String userId) async {
    try {
      final response =
          await _supabase
              .from('profiles')
              .select('user_id, first_name, last_name, username')
              .eq('user_id', userId)
              .maybeSingle();

      return response;
    } catch (error) {
      AppLogger.error('Error getting user profile: $error');
      return null;
    }
  }

  /// Helper method to format user name from profile
  static String _formatUserName(Map<String, dynamic>? profile) {
    if (profile == null) return 'Unknown';

    final firstName = profile['first_name'] as String? ?? '';
    final lastName = profile['last_name'] as String? ?? '';

    final fullName = '$firstName $lastName'.trim();
    return fullName.isEmpty ? 'Unknown' : fullName;
  }

  /// Helper method to get mutual friends between two users
  static Future<List<Map<String, dynamic>>> _getMutualFriends(
    String userAId,
    String userBId,
  ) async {
    try {
      AppLogger.info('Getting mutual friends between $userAId and $userBId');

      // Get friends of user A
      final userAFriends = await _getUserFriends(userAId);
      
      // Get friends of user B
      final userBFriends = await _getUserFriends(userBId);

      // Find common friends
      final mutualFriendIds = userAFriends.where((friendId) => 
        userBFriends.contains(friendId)
      ).toList();

      if (mutualFriendIds.isEmpty) {
        AppLogger.info('No mutual friends found');
        return [];
      }

      // Get profile information for mutual friends
      final mutualFriendsProfiles = <Map<String, dynamic>>[];
      
      for (final friendId in mutualFriendIds) {
        final profile = await _getUserProfile(friendId);
        if (profile != null) {
          mutualFriendsProfiles.add({
            'friend_id': friendId,
            'created_at': DateTime.now().toIso8601String(),
            'profiles': profile,
          });
        }
      }

      AppLogger.success('Found ${mutualFriendsProfiles.length} mutual friends');
      return mutualFriendsProfiles;
    } catch (error) {
      AppLogger.error('Error getting mutual friends: $error');
      return [];
    }
  }

  /// Helper method to get friends of friends for extended visibility
  static Future<List<String>> getFriendsOfFriends(String userId) async {
    try {
      AppLogger.info('Getting friends of friends for user: $userId');

      // Get direct friends
      final directFriends = await _getUserFriends(userId);
      
      // Get friends of each friend
      final friendsOfFriends = <String>{};
      
      for (final friendId in directFriends) {
        final friendsFriends = await _getUserFriends(friendId);
        friendsOfFriends.addAll(friendsFriends);
      }

      // Remove the original user and direct friends
      friendsOfFriends.remove(userId);
      friendsOfFriends.removeAll(directFriends);

      final result = friendsOfFriends.toList();
      AppLogger.success('Found ${result.length} friends of friends');
      return result;
    } catch (error) {
      AppLogger.error('Error getting friends of friends: $error');
      return [];
    }
  }
}
