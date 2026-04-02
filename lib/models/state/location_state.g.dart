// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LocationStateImpl _$$LocationStateImplFromJson(Map<String, dynamic> json) =>
    _$LocationStateImpl(
      currentAddress: json['currentAddress'] as String? ?? null,
      isLoading: json['isLoading'] as bool? ?? false,
      hasPermission: json['hasPermission'] as bool? ?? false,
      isLocationServiceEnabled:
          json['isLocationServiceEnabled'] as bool? ?? false,
      error: json['error'] as String? ?? null,
      lastUpdated: json['lastUpdated'] == null
          ? null
          : DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$$LocationStateImplToJson(_$LocationStateImpl instance) =>
    <String, dynamic>{
      'currentAddress': instance.currentAddress,
      'isLoading': instance.isLoading,
      'hasPermission': instance.hasPermission,
      'isLocationServiceEnabled': instance.isLocationServiceEnabled,
      'error': instance.error,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
    };
