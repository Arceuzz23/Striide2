import 'package:shared_preferences/shared_preferences.dart';
import 'package:striide_flutter/core/utils/logger.dart';
import 'package:striide_flutter/features/friends/services/friends_service.dart';

class FriendRequestNotificationService {
  static const String _lastViewedRequestsKey =
      'last_viewed_friend_requests_count';
  static const String _lastViewedTimestampKey =
      'last_viewed_friend_requests_timestamp';

  /// Check if there are new friend requests since last view
  static Future<bool> hasNewFriendRequests() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Get current friend requests count
      final currentRequests = await FriendsService.getFriendRequests();
      final currentCount = currentRequests.length;

      // Get last viewed count
      final lastViewedCount = prefs.getInt(_lastViewedRequestsKey) ?? 0;

      AppLogger.info(
        'Friend requests: current=$currentCount, lastViewed=$lastViewedCount',
      );

      // If current count is greater than last viewed, there are new requests
      return currentCount > lastViewedCount;
    } catch (e) {
      AppLogger.error('Error checking for new friend requests: $e');
      return false;
    }
  }

  /// Get the count of new friend requests
  static Future<int> getNewFriendRequestsCount() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Get current friend requests count
      final currentRequests = await FriendsService.getFriendRequests();
      final currentCount = currentRequests.length;

      // Get last viewed count
      final lastViewedCount = prefs.getInt(_lastViewedRequestsKey) ?? 0;

      // Return the difference (new requests)
      return (currentCount - lastViewedCount).clamp(0, currentCount);
    } catch (e) {
      AppLogger.error('Error getting new friend requests count: $e');
      return 0;
    }
  }

  /// Mark friend requests as viewed (call this when user opens friends screen)
  static Future<void> markFriendRequestsAsViewed() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Get current friend requests count
      final currentRequests = await FriendsService.getFriendRequests();
      final currentCount = currentRequests.length;

      // Save current count as last viewed
      await prefs.setInt(_lastViewedRequestsKey, currentCount);
      await prefs.setInt(
        _lastViewedTimestampKey,
        DateTime.now().millisecondsSinceEpoch,
      );

      AppLogger.info('Marked $currentCount friend requests as viewed');
    } catch (e) {
      AppLogger.error('Error marking friend requests as viewed: $e');
    }
  }

  /// Reset notification state (useful for testing or account changes)
  static Future<void> resetNotificationState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_lastViewedRequestsKey);
      await prefs.remove(_lastViewedTimestampKey);
      AppLogger.info('Friend request notification state reset');
    } catch (e) {
      AppLogger.error('Error resetting notification state: $e');
    }
  }

  /// Get last viewed timestamp
  static Future<DateTime?> getLastViewedTimestamp() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final timestamp = prefs.getInt(_lastViewedTimestampKey);
      return timestamp != null
          ? DateTime.fromMillisecondsSinceEpoch(timestamp)
          : null;
    } catch (e) {
      AppLogger.error('Error getting last viewed timestamp: $e');
      return null;
    }
  }
}
