import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/utils/logger.dart';
import '../core/constants/app_constants.dart';
import '../models/state/app_settings_state.dart';

part 'app_settings_provider.g.dart';

@riverpod
class AppSettingsNotifier extends _$AppSettingsNotifier {
  @override
  Future<AppSettingsState> build() async {
    // Load settings from SharedPreferences
    return await _loadSettings();
  }

  /// Load settings from SharedPreferences
  Future<AppSettingsState> _loadSettings() async {
    try {
      AppLogger.info('Loading app settings');

      final prefs = await SharedPreferences.getInstance();

      final themeMode = _getThemeMode(prefs.getString(AppConstants.themeKey));
      final notificationsEnabled =
          prefs.getBool('notifications_enabled') ?? true;
      final locationServicesEnabled =
          prefs.getBool('location_services_enabled') ?? true;
      final analyticsEnabled = prefs.getBool('analytics_enabled') ?? true;
      final language = prefs.getString(AppConstants.languageKey) ?? 'en';
      final biometricAuthEnabled =
          prefs.getBool(AppConstants.biometricKey) ?? false;

      AppLogger.success('App settings loaded successfully');

      return AppSettingsState(
        themeMode: themeMode,
        notificationsEnabled: notificationsEnabled,
        locationServicesEnabled: locationServicesEnabled,
        analyticsEnabled: analyticsEnabled,
        language: language,
        biometricAuthEnabled: biometricAuthEnabled,
        lastUpdated: DateTime.now(),
      );
    } catch (error) {
      AppLogger.error('Error loading app settings: $error');
      return AppSettingsState(error: error.toString());
    }
  }

  /// Update theme mode
  Future<void> updateTheme(ThemeMode themeMode) async {
    final currentState = state.valueOrNull ?? const AppSettingsState();
    state = AsyncValue.data(currentState.copyWith(isLoading: true));

    try {
      AppLogger.info('Updating theme mode to: $themeMode');

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConstants.themeKey, themeMode.name);

      state = AsyncValue.data(
        currentState.copyWith(
          themeMode: themeMode,
          isLoading: false,
          lastUpdated: DateTime.now(),
        ),
      );

      AppLogger.success('Theme mode updated successfully');
    } catch (error) {
      AppLogger.error('Update theme failed: $error');

      state = AsyncValue.data(
        currentState.copyWith(isLoading: false, error: error.toString()),
      );
    }
  }

  /// Toggle notifications
  Future<void> toggleNotifications(bool enabled) async {
    final currentState = state.valueOrNull ?? const AppSettingsState();

    try {
      AppLogger.info('Toggling notifications: $enabled');

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('notifications_enabled', enabled);

      state = AsyncValue.data(
        currentState.copyWith(
          notificationsEnabled: enabled,
          lastUpdated: DateTime.now(),
        ),
      );

      AppLogger.success('Notifications setting updated successfully');
    } catch (error) {
      AppLogger.error('Toggle notifications failed: $error');

      state = AsyncValue.data(currentState.copyWith(error: error.toString()));
    }
  }

  /// Toggle location services
  Future<void> toggleLocationServices(bool enabled) async {
    final currentState = state.valueOrNull ?? const AppSettingsState();

    try {
      AppLogger.info('Toggling location services: $enabled');

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('location_services_enabled', enabled);

      state = AsyncValue.data(
        currentState.copyWith(
          locationServicesEnabled: enabled,
          lastUpdated: DateTime.now(),
        ),
      );

      AppLogger.success('Location services setting updated successfully');
    } catch (error) {
      AppLogger.error('Toggle location services failed: $error');

      state = AsyncValue.data(currentState.copyWith(error: error.toString()));
    }
  }

  /// Toggle analytics
  Future<void> toggleAnalytics(bool enabled) async {
    final currentState = state.valueOrNull ?? const AppSettingsState();

    try {
      AppLogger.info('Toggling analytics: $enabled');

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('analytics_enabled', enabled);

      state = AsyncValue.data(
        currentState.copyWith(
          analyticsEnabled: enabled,
          lastUpdated: DateTime.now(),
        ),
      );

      AppLogger.success('Analytics setting updated successfully');
    } catch (error) {
      AppLogger.error('Toggle analytics failed: $error');

      state = AsyncValue.data(currentState.copyWith(error: error.toString()));
    }
  }

  /// Update language
  Future<void> updateLanguage(String language) async {
    final currentState = state.valueOrNull ?? const AppSettingsState();
    state = AsyncValue.data(currentState.copyWith(isLoading: true));

    try {
      AppLogger.info('Updating language to: $language');

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConstants.languageKey, language);

      state = AsyncValue.data(
        currentState.copyWith(
          language: language,
          isLoading: false,
          lastUpdated: DateTime.now(),
        ),
      );

      AppLogger.success('Language updated successfully');
    } catch (error) {
      AppLogger.error('Update language failed: $error');

      state = AsyncValue.data(
        currentState.copyWith(isLoading: false, error: error.toString()),
      );
    }
  }

  /// Toggle biometric authentication
  Future<void> toggleBiometricAuth(bool enabled) async {
    final currentState = state.valueOrNull ?? const AppSettingsState();

    try {
      AppLogger.info('Toggling biometric auth: $enabled');

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(AppConstants.biometricKey, enabled);

      state = AsyncValue.data(
        currentState.copyWith(
          biometricAuthEnabled: enabled,
          lastUpdated: DateTime.now(),
        ),
      );

      AppLogger.success('Biometric auth setting updated successfully');
    } catch (error) {
      AppLogger.error('Toggle biometric auth failed: $error');

      state = AsyncValue.data(currentState.copyWith(error: error.toString()));
    }
  }

  /// Reset settings to defaults
  Future<void> resetSettings() async {
    final currentState = state.valueOrNull ?? const AppSettingsState();
    state = AsyncValue.data(currentState.copyWith(isLoading: true));

    try {
      AppLogger.info('Resetting app settings to defaults');

      final prefs = await SharedPreferences.getInstance();

      // Remove all settings keys
      await prefs.remove(AppConstants.themeKey);
      await prefs.remove('notifications_enabled');
      await prefs.remove('location_services_enabled');
      await prefs.remove('analytics_enabled');
      await prefs.remove(AppConstants.languageKey);
      await prefs.remove(AppConstants.biometricKey);

      // Reset to default state
      state = const AsyncValue.data(
        AppSettingsState(
          themeMode: ThemeMode.light,
          notificationsEnabled: true,
          locationServicesEnabled: true,
          analyticsEnabled: true,
          language: 'en',
          biometricAuthEnabled: false,
          isLoading: false,
        ),
      );

      AppLogger.success('App settings reset successfully');
    } catch (error) {
      AppLogger.error('Reset settings failed: $error');

      state = AsyncValue.data(
        currentState.copyWith(isLoading: false, error: error.toString()),
      );
    }
  }

  /// Get theme mode from string
  ThemeMode _getThemeMode(String? themeName) {
    switch (themeName) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
      default:
        return ThemeMode.light;
    }
  }

  /// Clear error state
  void clearError() {
    final currentState = state.valueOrNull;
    if (currentState != null) {
      state = AsyncValue.data(currentState.copyWith(error: null));
    }
  }
}

// Helper providers for easier access
@riverpod
ThemeMode currentTheme(CurrentThemeRef ref) {
  final settingsState = ref.watch(appSettingsNotifierProvider);
  return settingsState.whenOrNull(data: (state) => state.themeMode) ??
      ThemeMode.light;
}

@riverpod
bool notificationsEnabled(NotificationsEnabledRef ref) {
  final settingsState = ref.watch(appSettingsNotifierProvider);
  return settingsState.whenOrNull(
        data: (state) => state.notificationsEnabled,
      ) ??
      true;
}

@riverpod
bool locationServicesEnabled(LocationServicesEnabledRef ref) {
  final settingsState = ref.watch(appSettingsNotifierProvider);
  return settingsState.whenOrNull(
        data: (state) => state.locationServicesEnabled,
      ) ??
      true;
}

@riverpod
bool analyticsEnabled(AnalyticsEnabledRef ref) {
  final settingsState = ref.watch(appSettingsNotifierProvider);
  return settingsState.whenOrNull(data: (state) => state.analyticsEnabled) ??
      true;
}

@riverpod
String currentLanguage(CurrentLanguageRef ref) {
  final settingsState = ref.watch(appSettingsNotifierProvider);
  return settingsState.whenOrNull(data: (state) => state.language) ?? 'en';
}

@riverpod
bool biometricAuthEnabled(BiometricAuthEnabledRef ref) {
  final settingsState = ref.watch(appSettingsNotifierProvider);
  return settingsState.whenOrNull(
        data: (state) => state.biometricAuthEnabled,
      ) ??
      false;
}
