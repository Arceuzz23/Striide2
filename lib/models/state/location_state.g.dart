// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LocationState _$LocationStateFromJson(Map<String, dynamic> json) =>
    _LocationState(
      currentAddress: json['currentAddress'] as String? ?? null,
      isLoading: json['isLoading'] as bool? ?? false,
      hasPermission: json['hasPermission'] as bool? ?? false,
      isLocationServiceEnabled:
          json['isLocationServiceEnabled'] as bool? ?? false,
      error: json['error'] as String? ?? null,
      lastUpdated:
          json['lastUpdated'] == null
              ? null
              : DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$LocationStateToJson(_LocationState instance) =>
    <String, dynamic>{
      'currentAddress': instance.currentAddress,
      'isLoading': instance.isLoading,
      'hasPermission': instance.hasPermission,
      'isLocationServiceEnabled': instance.isLocationServiceEnabled,
      'error': instance.error,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
    };
