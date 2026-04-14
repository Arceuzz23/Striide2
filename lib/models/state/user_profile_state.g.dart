// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfileState _$UserProfileStateFromJson(Map<String, dynamic> json) =>
    _UserProfileState(
      profile:
          json['profile'] == null
              ? null
              : ProfileModel.fromJson(json['profile'] as Map<String, dynamic>),
      isLoading: json['isLoading'] as bool? ?? false,
      isUpdating: json['isUpdating'] as bool? ?? false,
      error: json['error'] as String? ?? null,
      lastUpdated:
          json['lastUpdated'] == null
              ? null
              : DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$UserProfileStateToJson(_UserProfileState instance) =>
    <String, dynamic>{
      'profile': instance.profile,
      'isLoading': instance.isLoading,
      'isUpdating': instance.isUpdating,
      'error': instance.error,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
    };
