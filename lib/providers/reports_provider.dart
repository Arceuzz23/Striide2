import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mp;
import '../core/utils/logger.dart';
import '../core/services/dynamic_report_visibility_service.dart';
import '../models/state/reports_state.dart';
import 'auth_provider.dart';

part 'reports_provider.g.dart';

@riverpod
class ReportsNotifier extends _$ReportsNotifier {
  @override
  Future<ReportsState> build() async {
    // Watch auth state to reload reports when auth changes
    final user = ref.watch(currentUserProvider);

    if (user == null) {
      return const ReportsState();
    }

    // Load visible reports for authenticated user
    return await _loadReports();
  }

  /// Load visible reports from service
  Future<ReportsState> _loadReports() async {
    try {
      final visibleReports =
          await DynamicReportVisibilityService.getVisibleReports();
      return ReportsState(reports: visibleReports, lastUpdated: DateTime.now());
    } catch (error) {
      AppLogger.error('Error loading reports: $error');
      return ReportsState(error: error.toString());
    }
  }

  /// Refresh reports
  Future<void> refreshReports() async {
    final currentState = state.whenOrNull(data: (v) => v) ?? const ReportsState();
    state = AsyncValue.data(
      currentState.copyWith(isRefreshing: true, error: null),
    );

    try {
      final updatedState = await _loadReports();
      state = AsyncValue.data(updatedState.copyWith(isRefreshing: false));
    } catch (error) {
      state = AsyncValue.data(
        currentState.copyWith(isRefreshing: false, error: error.toString()),
      );
    }
  }

  /// Silent refresh for real-time updates (doesn't show loading state)
  Future<void> refreshReportsSilently() async {
    try {
      final updatedState = await _loadReports();

      // Only update if there are actually new reports
      final currentState = state.whenOrNull(data: (v) => v);
      if (currentState != null &&
          currentState.reports.length != updatedState.reports.length) {
        state = AsyncValue.data(updatedState);
      }
    } catch (error) {
      AppLogger.error('Silent refresh failed: $error');
      // Don't update error state for silent refresh to avoid disrupting UI
    }
  }

  /// Create a new report
  Future<bool> createReport({
    required String description,
    required mp.Position position,
    required String address,
    List<String> mediaUrls = const [],
  }) async {
    try {
      final user = ref.read(currentUserProvider);
      if (user == null) {
        throw Exception('User not authenticated');
      }

      final supabase = Supabase.instance.client;
      final now = DateTime.now().toUtc().toIso8601String();

      final insertData = {
        'user_id': user.id,
        'description': description.trim(),
        'media_urls': mediaUrls,
        'coordinates':
            '${position.lat.toStringAsFixed(6)}, ${position.lng.toStringAsFixed(6)}',
        'location': address,
        'address': address,
        'created_at': now,
      };

      await supabase.from('reports').insert(insertData);

      // Refresh reports to include the new one
      await refreshReports();

      return true;
    } catch (error) {
      AppLogger.error('Report creation failed: $error');
      return false;
    }
  }

  /// Update an existing report
  Future<bool> updateReport(String reportId, Map<String, dynamic> data) async {
    try {
      final user = ref.read(currentUserProvider);
      if (user == null) {
        throw Exception('User not authenticated');
      }

      AppLogger.info('Updating report: $reportId');

      final supabase = Supabase.instance.client;

      // Add timestamp
      final updateData = {
        ...data,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      };

      await supabase
          .from('reports')
          .update(updateData)
          .eq('id', reportId)
          .eq(
            'user_id',
            user.id,
          ); // Ensure user can only update their own reports

      AppLogger.info('Report updated successfully');

      // Refresh reports to show updated data
      await refreshReports();

      return true;
    } catch (error) {
      AppLogger.error('Report update failed: $error');

      final currentState = state.whenOrNull(data: (v) => v) ?? const ReportsState();
      state = AsyncValue.data(currentState.copyWith(error: error.toString()));

      return false;
    }
  }

  /// Delete a report
  Future<bool> deleteReport(String reportId) async {
    try {
      final user = ref.read(currentUserProvider);
      if (user == null) {
        throw Exception('User not authenticated');
      }

      AppLogger.info('Deleting report: $reportId');

      final supabase = Supabase.instance.client;

      await supabase
          .from('reports')
          .delete()
          .eq('id', reportId)
          .eq(
            'user_id',
            user.id,
          ); // Ensure user can only delete their own reports

      AppLogger.info('Report deleted successfully');

      // Refresh reports to remove the deleted one
      await refreshReports();

      return true;
    } catch (error) {
      AppLogger.error('Report deletion failed: $error');

      final currentState = state.whenOrNull(data: (v) => v) ?? const ReportsState();
      state = AsyncValue.data(currentState.copyWith(error: error.toString()));

      return false;
    }
  }

  /// Vote on a report
  Future<bool> voteOnReport(String reportId, String voteType) async {
    try {
      final user = ref.read(currentUserProvider);
      if (user == null) {
        throw Exception('User not authenticated');
      }

      if (!['agree', 'disagree'].contains(voteType)) {
        throw Exception('Invalid vote type: $voteType');
      }

      AppLogger.info('Voting on report: $reportId with vote: $voteType');

      final supabase = Supabase.instance.client;

      // Check if user has already voted
      final existingVote =
          await supabase
              .from('report_votes')
              .select('id, vote_type')
              .eq('report_id', reportId)
              .eq('user_id', user.id)
              .maybeSingle();

      if (existingVote != null) {
        if (existingVote['vote_type'] == voteType) {
          // Same vote - remove it
          await supabase
              .from('report_votes')
              .delete()
              .eq('id', existingVote['id']);

          AppLogger.info('Vote removed');
        } else {
          // Different vote - update it
          await supabase
              .from('report_votes')
              .update({'vote_type': voteType})
              .eq('id', existingVote['id']);

          AppLogger.info('Vote updated');
        }
      } else {
        // New vote - insert it
        await supabase.from('report_votes').insert({
          'report_id': reportId,
          'user_id': user.id,
          'vote_type': voteType,
        });

        AppLogger.info('New vote added');
      }

      AppLogger.info('Vote operation completed successfully');

      // Notify dynamic visibility service about the vote
      await DynamicReportVisibilityService.onReportVoted(
        reportId,
        user.id,
        voteType,
      );

      // Refresh reports to update vote counts
      await refreshReports();

      return true;
    } catch (error) {
      AppLogger.error('Voting failed: $error');

      final currentState = state.whenOrNull(data: (v) => v) ?? const ReportsState();
      state = AsyncValue.data(currentState.copyWith(error: error.toString()));

      return false;
    }
  }

  /// Apply filters to reports
  void applyFilters(Map<String, dynamic> filters) {
    final currentState = state.whenOrNull(data: (v) => v) ?? const ReportsState();
    state = AsyncValue.data(currentState.copyWith(filters: filters));
  }

  /// Clear error state
  void clearError() {
    final currentState = state.whenOrNull(data: (v) => v);
    if (currentState != null) {
      state = AsyncValue.data(currentState.copyWith(error: null));
    }
  }
}

// Helper providers for easier access
@riverpod
List<Map<String, dynamic>> visibleReports(Ref ref) {
  final reportsState = ref.watch(reportsProvider);
  return reportsState.whenOrNull(data: (state) => state.reports) ?? [];
}

@riverpod
bool isReportsLoading(Ref ref) {
  final reportsState = ref.watch(reportsProvider);
  return reportsState.isLoading;
}

@riverpod
bool isReportsRefreshing(Ref ref) {
  final reportsState = ref.watch(reportsProvider);
  return reportsState.whenOrNull(data: (state) => state.isRefreshing) ?? false;
}

@riverpod
String? reportsError(Ref ref) {
  final reportsState = ref.watch(reportsProvider);
  return reportsState.whenOrNull(data: (state) => state.error);
}
