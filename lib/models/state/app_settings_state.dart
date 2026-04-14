import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';

part 'app_settings_state.freezed.dart';
part 'app_settings_state.g.dart';

@freezed
abstract class AppSettingsState with _$AppSettingsState {
  const factory AppSettingsState({
    @Default(ThemeMode.light) ThemeMode themeMode,
    @Default(true) bool notificationsEnabled,
    @Default(true) bool locationServicesEnabled,
    @Default(true) bool analyticsEnabled,
    @Default('en') String language,
    @Default(false) bool biometricAuthEnabled,
    @Default(false) bool isLoading,
    @Default(null) String? error,
    @Default(null) DateTime? lastUpdated,
  }) = _AppSettingsState;

  factory AppSettingsState.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsStateFromJson(json);
}

@freezed
class AppSettingsEvent with _$AppSettingsEvent {
  const factory AppSettingsEvent.updateTheme({required ThemeMode themeMode}) =
      UpdateThemeEvent;

  const factory AppSettingsEvent.toggleNotifications({required bool enabled}) =
      ToggleNotificationsEvent;

  const factory AppSettingsEvent.toggleLocationServices({
    required bool enabled,
  }) = ToggleLocationServicesEvent;

  const factory AppSettingsEvent.toggleAnalytics({required bool enabled}) =
      ToggleAnalyticsEvent;

  const factory AppSettingsEvent.updateLanguage({required String language}) =
      UpdateLanguageEvent;

  const factory AppSettingsEvent.toggleBiometricAuth({required bool enabled}) =
      ToggleBiometricAuthEvent;

  const factory AppSettingsEvent.load() = LoadSettingsEvent;

  const factory AppSettingsEvent.reset() = ResetSettingsEvent;
}
