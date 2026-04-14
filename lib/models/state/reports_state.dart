import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mp;

part 'reports_state.freezed.dart';
part 'reports_state.g.dart';

@freezed
abstract class ReportsState with _$ReportsState {
  const factory ReportsState({
    @Default([]) List<Map<String, dynamic>> reports,
    @Default(false) bool isLoading,
    @Default(false) bool isRefreshing,
    @Default(null) String? error,
    @Default(null) DateTime? lastUpdated,
    @Default({}) Map<String, dynamic> filters,
  }) = _ReportsState;

  factory ReportsState.fromJson(Map<String, dynamic> json) =>
      _$ReportsStateFromJson(json);
}

@freezed
class ReportsEvent with _$ReportsEvent {
  const factory ReportsEvent.load() = LoadReportsEvent;

  const factory ReportsEvent.refresh() = RefreshReportsEvent;

  const factory ReportsEvent.create({
    required String description,
    required mp.Position position,
    required String address,
    @Default([]) List<String> mediaUrls,
  }) = CreateReportEvent;

  const factory ReportsEvent.update({
    required String reportId,
    required Map<String, dynamic> data,
  }) = UpdateReportEvent;

  const factory ReportsEvent.delete({required String reportId}) =
      DeleteReportEvent;

  const factory ReportsEvent.vote({
    required String reportId,
    required String voteType, // 'agree' or 'disagree'
  }) = VoteReportEvent;

  const factory ReportsEvent.filter({required Map<String, dynamic> filters}) =
      FilterReportsEvent;
}
