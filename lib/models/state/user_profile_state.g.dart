// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserProfileStateImpl _$$UserProfileStateImplFromJson(
        Map<String, dynamic> json) =>
    _$UserProfileStateImpl(
      profile: json['profile'] == null
          ? null
          : ProfileModel.fromJson(json['profile'] as Map<String, dynamic>),
      isLoading: json['isLoading'] as bool? ?? false,
      isUpdating: json['isUpdating'] as bool? ?? false,
      error: json['error'] as String? ?? null,
      lastUpdated: json['lastUpdated'] == null
          ? null
          : DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$$UserProfileStateImplToJson(
        _$UserProfileStateImpl instance) =>
    <String, dynamic>{
      'profile': instance.profile,
      'isLoading': instance.isLoading,
      'isUpdating': instance.isUpdating,
      'error': instance.error,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
    };
