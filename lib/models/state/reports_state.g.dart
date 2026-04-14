// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reports_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReportsState _$ReportsStateFromJson(Map<String, dynamic> json) =>
    _ReportsState(
      reports:
          (json['reports'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      isLoading: json['isLoading'] as bool? ?? false,
      isRefreshing: json['isRefreshing'] as bool? ?? false,
      error: json['error'] as String? ?? null,
      lastUpdated:
          json['lastUpdated'] == null
              ? null
              : DateTime.parse(json['lastUpdated'] as String),
      filters: json['filters'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$ReportsStateToJson(_ReportsState instance) =>
    <String, dynamic>{
      'reports': instance.reports,
      'isLoading': instance.isLoading,
      'isRefreshing': instance.isRefreshing,
      'error': instance.error,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
      'filters': instance.filters,
    };
