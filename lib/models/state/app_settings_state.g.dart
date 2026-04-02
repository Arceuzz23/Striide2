// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppSettingsStateImpl _$$AppSettingsStateImplFromJson(
        Map<String, dynamic> json) =>
    _$AppSettingsStateImpl(
      themeMode: $enumDecodeNullable(_$ThemeModeEnumMap, json['themeMode']) ??
          ThemeMode.light,
      notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
      locationServicesEnabled: json['locationServicesEnabled'] as bool? ?? true,
      analyticsEnabled: json['analyticsEnabled'] as bool? ?? true,
      language: json['language'] as String? ?? 'en',
      biometricAuthEnabled: json['biometricAuthEnabled'] as bool? ?? false,
      isLoading: json['isLoading'] as bool? ?? false,
      error: json['error'] as String? ?? null,
      lastUpdated: json['lastUpdated'] == null
          ? null
          : DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$$AppSettingsStateImplToJson(
        _$AppSettingsStateImpl instance) =>
    <String, dynamic>{
      'themeMode': _$ThemeModeEnumMap[instance.themeMode]!,
      'notificationsEnabled': instance.notificationsEnabled,
      'locationServicesEnabled': instance.locationServicesEnabled,
      'analyticsEnabled': instance.analyticsEnabled,
      'language': instance.language,
      'biometricAuthEnabled': instance.biometricAuthEnabled,
      'isLoading': instance.isLoading,
      'error': instance.error,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
    };

const _$ThemeModeEnumMap = {
  ThemeMode.system: 'system',
  ThemeMode.light: 'light',
  ThemeMode.dark: 'dark',
};
