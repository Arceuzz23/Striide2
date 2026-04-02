import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/core/utils/logger.dart';

/// Service to determine which reports should be visible to a user
/// based on their social connections
class ReportVisibilityService {
  static final SupabaseClient _supabase = Supabase.instance.client;

  /// Get all reports that should be visible to the current user
  /// This includes:
  /// - Reports created by the user
  /// - Reports created by user's friends
  /// - Reports created by user's friends' friends
  static Future<List<Map<String, dynamic>>> getVisibleReports() async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        AppLogger.warning('User not authenticated');
        return [];
      }

      final userId = currentUser.id;

      // Get all user IDs whose reports should be visible
      final visibleUserIds = await getVisibleUserIds(userId);

      if (visibleUserIds.isEmpty) {
        return [];
      }

      // Query reports from all visible users
      final response = await _supabase
          .from('reports')
          .select(
            'id, coordinates, location, address, description, created_at, user_id, media_urls, agreed, disagreed',
          )
          .inFilter('user_id', visibleUserIds)
          .order('created_at', ascending: false)
          .limit(200); // Limit to most recent 200 reports for performance

      final reports = List<Map<String, dynamic>>.from(response);

      return reports;
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get visible reports: $e'),
        stackTrace,
        context: 'ReportVisibilityService.getVisibleReports',
      );
      return [];
    }
  }

  /// Get all user IDs whose reports should be visible to the given user
  /// Returns a list containing:
  /// - The user's own ID
  /// - All friend IDs
  /// - All friends of friends IDs
  static Future<List<String>> getVisibleUserIds(String userId) async {
    try {
      final Set<String> visibleUserIds = {userId}; // Include user's own reports

      // Get user's direct friends
      final directFriends = await _getDirectFriends(userId);
      visibleUserIds.addAll(directFriends);

      // Get friends of friends
      final friendsOfFriends = await _getFriendsOfFriends(directFriends);
      visibleUserIds.addAll(friendsOfFriends);

      final totalVisibleUsers = visibleUserIds.length;

      return visibleUserIds.toList();
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get visible user IDs: $e'),
        stackTrace,
        context: 'ReportVisibilityService._getVisibleUserIds',
      );
      return [userId]; // Return at least the user's own ID
    }
  }

  /// Get all direct friends of a user (accepted friendships only)
  static Future<List<String>> _getDirectFriends(String userId) async {
    try {
      // Query friendships where the user is either the user_id or friend_id
      // No need to check status - if it's in the friends table, it's already accepted
      final response = await _supabase
          .from('friends')
          .select('user_id, friend_id')
          .or('user_id.eq.$userId,friend_id.eq.$userId');

      final friendIds = <String>[];

      for (final friendship in response) {
        final userId1 = friendship['user_id'] as String;
        final userId2 = friendship['friend_id'] as String;

        // Add the other user's ID (not the current user's ID)
        if (userId1 == userId) {
          friendIds.add(userId2);
        } else {
          friendIds.add(userId1);
        }
      }

      return friendIds;
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get direct friends: $e'),
        stackTrace,
        context: 'ReportVisibilityService._getDirectFriends',
      );
      return [];
    }
  }

  /// Get friends of friends (2nd degree connections)
  static Future<List<String>> _getFriendsOfFriends(
    List<String> directFriends,
  ) async {
    try {
      if (directFriends.isEmpty) {
        return [];
      }

      final Set<String> friendsOfFriends = {};

      // For each direct friend, get their friends
      for (final friendId in directFriends) {
        final friendsFriends = await _getDirectFriends(friendId);

        // Add friends of friends, but exclude direct friends and the original user
        for (final friendOfFriendId in friendsFriends) {
          if (!directFriends.contains(friendOfFriendId)) {
            friendsOfFriends.add(friendOfFriendId);
          }
        }
      }

      return friendsOfFriends.toList();
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get friends of friends: $e'),
        stackTrace,
        context: 'ReportVisibilityService._getFriendsOfFriends',
      );
      return [];
    }
  }

  /// Get visible reports with additional metadata about the relationship
  /// to the current user (useful for UI differentiation)
  static Future<List<Map<String, dynamic>>>
  getVisibleReportsWithRelationship() async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        return [];
      }

      final userId = currentUser.id;

      // Get relationship mappings
      final directFriends = await _getDirectFriends(userId);
      final friendsOfFriends = await _getFriendsOfFriends(directFriends);

      // Get all visible reports
      final reports = await getVisibleReports();

      // Add relationship metadata to each report
      for (final report in reports) {
        final reportUserId = report['user_id'] as String;

        if (reportUserId == userId) {
          report['relationship'] = 'self';
        } else if (directFriends.contains(reportUserId)) {
          report['relationship'] = 'friend';
        } else if (friendsOfFriends.contains(reportUserId)) {
          report['relationship'] = 'friend_of_friend';
        } else {
          report['relationship'] = 'unknown';
        }
      }

      return reports;
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get visible reports with relationship: $e'),
        stackTrace,
        context: 'ReportVisibilityService.getVisibleReportsWithRelationship',
      );
      return [];
    }
  }

  /// Check if a specific report should be visible to the current user
  static Future<bool> isReportVisible(String reportId) async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        return false;
      }

      // Get the report's user_id
      final reportResponse =
          await _supabase
              .from('reports')
              .select('user_id')
              .eq('id', reportId)
              .maybeSingle();

      if (reportResponse == null) {
        return false;
      }

      final reportUserId = reportResponse['user_id'] as String;
      final visibleUserIds = await getVisibleUserIds(currentUser.id);

      return visibleUserIds.contains(reportUserId);
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to check report visibility: $e'),
        stackTrace,
        context: 'ReportVisibilityService.isReportVisible',
      );
      return false;
    }
  }

  /// Get statistics about visible reports
  static Future<Map<String, int>> getVisibilityStats() async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        return {};
      }

      final userId = currentUser.id;
      final directFriends = await _getDirectFriends(userId);
      final friendsOfFriends = await _getFriendsOfFriends(directFriends);

      // Count reports by relationship type
      final userReports = await _countReportsByUser(userId);
      final friendReports = await _countReportsByUsers(directFriends);
      final friendOfFriendReports = await _countReportsByUsers(
        friendsOfFriends,
      );

      return {
        'self_reports': userReports,
        'friend_reports': friendReports,
        'friend_of_friend_reports': friendOfFriendReports,
        'total_visible_reports':
            userReports + friendReports + friendOfFriendReports,
        'direct_friends_count': directFriends.length,
        'friends_of_friends_count': friendsOfFriends.length,
      };
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get visibility stats: $e'),
        stackTrace,
        context: 'ReportVisibilityService.getVisibilityStats',
      );
      return {};
    }
  }

  /// Count reports created by a specific user
  static Future<int> _countReportsByUser(String userId) async {
    try {
      final response = await _supabase
          .from('reports')
          .select('id')
          .eq('user_id', userId);

      return response.length;
    } catch (e) {
      AppLogger.error('Failed to count reports for user $userId: $e');
      return 0;
    }
  }

  /// Count reports created by multiple users
  static Future<int> _countReportsByUsers(List<String> userIds) async {
    try {
      if (userIds.isEmpty) return 0;

      final response = await _supabase
          .from('reports')
          .select('id')
          .inFilter('user_id', userIds);

      return response.length;
    } catch (e) {
      AppLogger.error('Failed to count reports for users: $e');
      return 0;
    }
  }
}
