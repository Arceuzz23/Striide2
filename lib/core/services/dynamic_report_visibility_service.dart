import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/core/utils/logger.dart';
import 'report_visibility_service.dart';
import 'relations_service.dart';

/// Enhanced report visibility service that considers dynamic interactions
/// like upvotes to expand visibility beyond direct friend connections
class DynamicReportVisibilityService {
  static final SupabaseClient _supabase = Supabase.instance.client;

  // Cache for visible user IDs to avoid repeated database calls
  static final Map<String, List<String>> _visibleUserIdsCache = {};
  static final Map<String, DateTime> _cacheTimestamps = {};
  static const Duration _cacheValidityDuration = Duration(minutes: 5);

  /// Get all reports that should be visible to the current user
  /// This includes:
  /// - Reports created by the user
  /// - Reports created by user's friends
  /// - Reports created by user's friends' friends
  /// - Reports that became visible due to upvotes from friends
  static Future<List<Map<String, dynamic>>> getVisibleReports() async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        AppLogger.warning('User not authenticated');
        return [];
      }

      final userId = currentUser.id;

      // Use parallel execution for better performance
      final futures = await Future.wait([
        _getCachedVisibleUserIds(userId),
        _getUpvoteVisibleReports(userId),
      ]);

      final visibleUserIds = futures[0] as List<String>;
      final upvoteVisibleReports = futures[1] as List<Map<String, dynamic>>;

      if (visibleUserIds.isEmpty) {
        return upvoteVisibleReports.take(50).toList(); // Return some upvote-visible reports
      }

      // Query reports from all visible users with optimized query
      final response = await _supabase
          .from('reports')
          .select(
            'id, coordinates, location, address, description, created_at, user_id, media_urls, agreed, disagreed',
          )
          .inFilter('user_id', visibleUserIds)
          .order('created_at', ascending: false)
          .limit(100); // Reduced limit for faster initial load

      final reports = List<Map<String, dynamic>>.from(response);

      // Use Set for faster deduplication
      final reportIds = <String>{};
      final allReports = <Map<String, dynamic>>[];

      // Add main reports first
      for (final report in reports) {
        final reportId = report['id'] as String;
        if (!reportIds.contains(reportId)) {
          reportIds.add(reportId);
          allReports.add(report);
        }
      }

      // Add upvote-visible reports
      for (final upvoteReport in upvoteVisibleReports) {
        final reportId = upvoteReport['id'] as String;
        if (!reportIds.contains(reportId)) {
          reportIds.add(reportId);
          allReports.add(upvoteReport);
        }
      }

      // Sort by created_at descending (already sorted from DB, but merge may change order)
      allReports.sort((a, b) {
        final aTime = DateTime.parse(a['created_at']);
        final bTime = DateTime.parse(b['created_at']);
        return bTime.compareTo(aTime);
      });

      return allReports.take(100).toList(); // Return top 100 for faster loading
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get visible reports: $e'),
        stackTrace,
        context: 'DynamicReportVisibilityService.getVisibleReports',
      );
      return [];
    }
  }

  /// Get visible user IDs with caching for better performance
  static Future<List<String>> _getCachedVisibleUserIds(String userId) async {
    final now = DateTime.now();
    final cacheKey = userId;

    // Check if we have valid cached data
    if (_visibleUserIdsCache.containsKey(cacheKey) && 
        _cacheTimestamps.containsKey(cacheKey)) {
      final cacheTime = _cacheTimestamps[cacheKey]!;
      if (now.difference(cacheTime) < _cacheValidityDuration) {
        AppLogger.info('Using cached visible user IDs for $userId');
        return _visibleUserIdsCache[cacheKey]!;
      }
    }

    // Cache miss or expired, fetch fresh data
    final visibleUserIds = await _getVisibleUserIds(userId);
    
    // Update cache
    _visibleUserIdsCache[cacheKey] = visibleUserIds;
    _cacheTimestamps[cacheKey] = now;
    
    return visibleUserIds;
  }

  /// Get all user IDs whose reports should be visible to the given user
  /// This includes:
  /// - The user themselves
  /// - User's direct friends
  /// - User's friends' friends (extended reach)
  /// - Users whose reports were upvoted by user's friends or friends of friends
  static Future<List<String>> _getVisibleUserIds(String userId) async {
    try {
      final visibleUsers = <String>{userId}; // Include self

      // Get direct friends
      final directFriends = await _getDirectFriends(userId);
      visibleUsers.addAll(directFriends);

      // Get friends of friends using RelationsService for extended reach
      final friendsOfFriends = await RelationsService.getFriendsOfFriends(userId);
      visibleUsers.addAll(friendsOfFriends);

      AppLogger.info(
        'Visible user IDs for $userId: ${visibleUsers.length} users (${directFriends.length} direct friends + ${friendsOfFriends.length} friends of friends)',
      );
      return visibleUsers.toList();
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get visible user IDs: $e'),
        stackTrace,
        context: 'DynamicReportVisibilityService._getVisibleUserIds',
      );
      return [userId]; // At minimum, user can see their own reports
    }
  }

  /// Get reports that became visible through upvotes
  /// Logic: If a friend (B) or friend of friend (C) upvotes a report from A,
  /// then the user should be able to see that report
  static Future<List<Map<String, dynamic>>> _getUpvoteVisibleReports(
    String userId,
  ) async {
    try {
      AppLogger.info('Getting upvote-visible reports for user: $userId');

      // Get user's direct friends
      final directFriends = await _getDirectFriends(userId);

      // Get friends of friends for extended reach
      final friendsOfFriends = await RelationsService.getFriendsOfFriends(userId);

      // Combine both groups
      final allInfluencers = <String>{...directFriends, ...friendsOfFriends};

      if (allInfluencers.isEmpty) {
        return [];
      }

      // Get reports that were upvoted by user's friends or friends of friends
      final upvotedReportIds = await _getReportsUpvotedByFriends(allInfluencers.toList());

      if (upvotedReportIds.isEmpty) {
        return [];
      }

      // Get the actual report data for upvoted reports
      final upvotedReports = await _getReportsByIds(upvotedReportIds);

      // Filter out reports that are already visible through normal friendship
      final visibleUserIds = await _getVisibleUserIds(userId);
      final additionalReports =
          upvotedReports.where((report) {
            final reportUserId = report['user_id'] as String;
            return !visibleUserIds.contains(reportUserId);
          }).toList();

      AppLogger.info(
        'Found ${additionalReports.length} additional reports visible through upvotes from ${directFriends.length} friends and ${friendsOfFriends.length} friends of friends',
      );

      return additionalReports;
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get upvote-visible reports: $e'),
        stackTrace,
        context: 'DynamicReportVisibilityService._getUpvoteVisibleReports',
      );
      return [];
    }
  }

  /// Get direct friends of a user
  static Future<List<String>> _getDirectFriends(String userId) async {
    try {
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
        context: 'DynamicReportVisibilityService._getDirectFriends',
      );
      return [];
    }
  }

  /// Get report IDs that were upvoted by the given list of friends
  static Future<Set<String>> _getReportsUpvotedByFriends(
    List<String> friendIds,
  ) async {
    try {
      if (friendIds.isEmpty) return {};

      // Query report_votes table for upvotes by friends
      final response = await _supabase
          .from('report_votes')
          .select('report_id')
          .inFilter('user_id', friendIds)
          .eq('vote_type', 'agree'); // Only consider upvotes (agree votes)

      final upvotedReportIds = <String>{};
      for (final vote in response) {
        upvotedReportIds.add(vote['report_id'] as String);
      }

      AppLogger.info(
        'Found ${upvotedReportIds.length} reports upvoted by friends',
      );
      return upvotedReportIds;
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get upvoted reports: $e'),
        stackTrace,
        context: 'DynamicReportVisibilityService._getReportsUpvotedByFriends',
      );
      return {};
    }
  }

  /// Get report data by report IDs
  static Future<List<Map<String, dynamic>>> _getReportsByIds(
    Set<String> reportIds,
  ) async {
    try {
      if (reportIds.isEmpty) return [];

      final response = await _supabase
          .from('reports')
          .select(
            'id, coordinates, location, address, description, created_at, user_id, media_urls, agreed, disagreed',
          )
          .inFilter('id', reportIds.toList());

      return List<Map<String, dynamic>>.from(response);
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get reports by IDs: $e'),
        stackTrace,
        context: 'DynamicReportVisibilityService._getReportsByIds',
      );
      return [];
    }
  }

  /// Check if a specific report should be visible to the current user
  /// considering both static friendship and dynamic upvote visibility
  static Future<bool> isReportVisible(String reportId) async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        return false;
      }

      final userId = currentUser.id;

      // First check base visibility (friendships)
      final baseVisible = await ReportVisibilityService.isReportVisible(
        reportId,
      );
      if (baseVisible) {
        return true;
      }

      // Check if visible through upvotes
      final directFriends = await _getDirectFriends(userId);
      final upvotedReportIds = await _getReportsUpvotedByFriends(directFriends);

      return upvotedReportIds.contains(reportId);
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to check dynamic report visibility: $e'),
        stackTrace,
        context: 'DynamicReportVisibilityService.isReportVisible',
      );
      return false;
    }
  }

  /// Get visibility statistics including dynamic visibility
  static Future<Map<String, int>> getVisibilityStats() async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        return {};
      }

      final userId = currentUser.id;

      // Get base stats
      final baseStats = await ReportVisibilityService.getVisibilityStats();

      // Get additional upvote-visible reports count
      final upvoteVisibleReports = await _getUpvoteVisibleReports(userId);

      return {
        ...baseStats,
        'upvote_visible_reports': upvoteVisibleReports.length,
        'total_dynamic_visible_reports':
            (baseStats['total_visible_reports'] ?? 0) +
            upvoteVisibleReports.length,
      };
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get dynamic visibility stats: $e'),
        stackTrace,
        context: 'DynamicReportVisibilityService.getVisibilityStats',
      );
      return {};
    }
  }

  /// Get list of users who upvoted a specific report that are friends/friends of friends
  /// Returns list with user info and relationship status
  static Future<List<Map<String, dynamic>>> getFriendUpvotersForReport(
    String reportId,
    String currentUserId,
  ) async {
    try {
      AppLogger.info('Getting friend upvoters for report: $reportId');

      // Optimized: Get friends and upvoters in parallel
      final futures = await Future.wait<dynamic>([
        _getDirectFriends(currentUserId),
        RelationsService.getFriendsOfFriends(currentUserId),
        _supabase
            .from('report_votes')
            .select('user_id, created_at')
            .eq('report_id', reportId)
            .eq('vote_type', 'agree'),
      ]);

      final directFriends = futures[0] as List<String>;
      final friendsOfFriends = futures[1] as List<String>;
      final allVotes = futures[2] as List<dynamic>;

      final allFriends = <String>{...directFriends, ...friendsOfFriends};

      if (allFriends.isEmpty || allVotes.isEmpty) {
        return [];
      }

      // Filter votes to only include friends/friends of friends
      final friendUpvotes = allVotes.where((vote) {
        final userId = vote['user_id'] as String;
        return allFriends.contains(userId);
      }).toList();

      if (friendUpvotes.isEmpty) {
        return [];
      }

      final upvoterIds = friendUpvotes.map((vote) => vote['user_id'] as String).toList();

      // Get profile information for upvoters
      final profiles = await _supabase
          .from('profiles')
          .select('user_id, first_name, last_name, username')
          .inFilter('user_id', upvoterIds);

      // Combine vote data with profile data and relationship info
      final upvoters = <Map<String, dynamic>>[];
      for (final vote in friendUpvotes) {
        final userId = vote['user_id'] as String;
        final profile = profiles.firstWhere(
          (p) => p['user_id'] == userId,
          orElse: () => <String, dynamic>{},
        );

        if (profile.isNotEmpty) {
          // Get proper relationship status instead of hardcoded "Your circle"
          String relationshipStatus = 'Unknown connection';
          try {
            relationshipStatus = await RelationsService.getDisplayRelation(
              currentUserId,
              userId,
            );
          } catch (e) {
            AppLogger.warning('Failed to get relationship for upvoter $userId: $e');
          }

          upvoters.add({
            'user_id': userId,
            'first_name': profile['first_name'] ?? '',
            'last_name': profile['last_name'] ?? '',
            'username': profile['username'] ?? '',
            'relationship': relationshipStatus,
            'voted_at': vote['created_at'],
          });
        }
      }

      AppLogger.info('Found ${upvoters.length} friend upvoters for report: $reportId');
      return upvoters;
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get friend upvoters: $e'),
        stackTrace,
        context: 'DynamicReportVisibilityService.getFriendUpvotersForReport',
      );
      return [];
    }
  }

  /// Check if a report is visible only due to friend upvotes (not friendship with creator)
  static Future<bool> isReportVisibleDueToUpvotes(
    String reportId,
    String currentUserId,
  ) async {
    try {
      // Get the report creator
      final reportResponse = await _supabase
          .from('reports')
          .select('user_id')
          .eq('id', reportId)
          .maybeSingle();

      if (reportResponse == null) {
        return false;
      }

      final reportCreatorId = reportResponse['user_id'] as String;

      // Check if user is friends with the report creator
      final visibleUserIds = await _getVisibleUserIds(currentUserId);
      final isCreatorVisible = visibleUserIds.contains(reportCreatorId);

      if (isCreatorVisible) {
        // Report is visible through friendship, not upvotes
        return false;
      }

      // Check if report is visible through upvotes
      final directFriends = await _getDirectFriends(currentUserId);
      final friendsOfFriends = await RelationsService.getFriendsOfFriends(currentUserId);
      final allFriends = <String>{...directFriends, ...friendsOfFriends};

      if (allFriends.isEmpty) {
        return false;
      }

      // Check if any friends upvoted this report
      final upvotedReportIds = await _getReportsUpvotedByFriends(allFriends.toList());
      return upvotedReportIds.contains(reportId);
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to check if report visible due to upvotes: $e'),
        stackTrace,
        context: 'DynamicReportVisibilityService.isReportVisibleDueToUpvotes',
      );
      return false;
    }
  }

  /// Handle when a user votes on a report
  /// This method should be called after a vote is successfully recorded
  /// to potentially refresh visibility for affected users
  static Future<void> onReportVoted(
    String reportId,
    String voterId,
    String voteType,
  ) async {
    try {
      if (voteType != 'agree') {
        // Only upvotes affect visibility
        return;
      }

      AppLogger.info('Processing vote visibility update for report: $reportId');

      // Get the voter's direct friends who might now see this report
      final voterFriends = await _getDirectFriends(voterId);

      // Get friends of friends for extended reach
      final friendsOfFriends = await RelationsService.getFriendsOfFriends(voterId);

      // Combine both groups for extended notification reach
      final allAffectedUsers = <String>{...voterFriends, ...friendsOfFriends};

      AppLogger.info(
        'Vote may affect visibility for ${voterFriends.length} direct friends and ${friendsOfFriends.length} friends of friends (${allAffectedUsers.length} total unique users)',
      );

      // Store the extended visibility information
      await _recordExtendedVisibility(reportId, voterId, allAffectedUsers.toList());

      // Note: In a real-time system, you might want to notify these users
      // or trigger a cache refresh for them. For now, we log and record the event.
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to process vote visibility update: $e'),
        stackTrace,
        context: 'DynamicReportVisibilityService.onReportVoted',
      );
    }
  }

  /// Get reports with relationship metadata including dynamic visibility source
  static Future<List<Map<String, dynamic>>>
  getVisibleReportsWithRelationship() async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        return [];
      }

      final userId = currentUser.id;

      // Get base visible reports with relationships
      final baseReports =
          await ReportVisibilityService.getVisibleReportsWithRelationship();

      // Get upvote-visible reports
      final upvoteVisibleReports = await _getUpvoteVisibleReports(userId);

      // Mark upvote-visible reports
      for (final report in upvoteVisibleReports) {
        report['relationship'] = 'upvote_visible';
        report['visibility_source'] = 'friend_upvote';
      }

      // Merge and deduplicate
      final allReports = [...baseReports];
      for (final upvoteReport in upvoteVisibleReports) {
        final reportId = upvoteReport['id'];
        if (!allReports.any((r) => r['id'] == reportId)) {
          allReports.add(upvoteReport);
        }
      }

      // Sort by created_at descending
      allReports.sort((a, b) {
        final aTime = DateTime.parse(a['created_at']);
        final bTime = DateTime.parse(b['created_at']);
        return bTime.compareTo(aTime);
      });

      return allReports;
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to get visible reports with relationship: $e'),
        stackTrace,
        context:
            'DynamicReportVisibilityService.getVisibleReportsWithRelationship',
      );
      return [];
    }
  }

  /// Record extended visibility information for a report vote
  /// This helps track which users gained visibility to a report through votes
  static Future<void> _recordExtendedVisibility(
    String reportId,
    String voterId,
    List<String> affectedUserIds,
  ) async {
    try {
      AppLogger.info(
        'Recording extended visibility for report $reportId affecting ${affectedUserIds.length} users',
      );

      // In a production system, you might want to store this information
      // in a dedicated table for analytics or notification purposes
      // For now, we'll just log it as the infrastructure for extended
      // visibility tracking would depend on your specific requirements

      for (final userId in affectedUserIds) {
        AppLogger.debug(
          'Report $reportId now potentially visible to user $userId due to vote by $voterId',
        );
      }

      AppLogger.success('Extended visibility recorded successfully');
    } catch (e) {
      AppLogger.error('Error recording extended visibility: $e');
    }
  }
}
