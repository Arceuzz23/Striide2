// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$currentThemeHash() => r'55b625d9f495156b3e0271618284091d7f85cd0f';

/// See also [currentTheme].
@ProviderFor(currentTheme)
final currentThemeProvider = AutoDisposeProvider<ThemeMode>.internal(
  currentTheme,
  name: r'currentThemeProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$currentThemeHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CurrentThemeRef = AutoDisposeProviderRef<ThemeMode>;
String _$notificationsEnabledHash() =>
    r'11619ccb75586eb6cc22e865ac0975fca207e4eb';

/// See also [notificationsEnabled].
@ProviderFor(notificationsEnabled)
final notificationsEnabledProvider = AutoDisposeProvider<bool>.internal(
  notificationsEnabled,
  name: r'notificationsEnabledProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$notificationsEnabledHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef NotificationsEnabledRef = AutoDisposeProviderRef<bool>;
String _$locationServicesEnabledHash() =>
    r'a642a88d3c25fd98ce4253715583a49e29b03aeb';

/// See also [locationServicesEnabled].
@ProviderFor(locationServicesEnabled)
final locationServicesEnabledProvider = AutoDisposeProvider<bool>.internal(
  locationServicesEnabled,
  name: r'locationServicesEnabledProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$locationServicesEnabledHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef LocationServicesEnabledRef = AutoDisposeProviderRef<bool>;
String _$analyticsEnabledHash() => r'3a03e802597761adc034e0fafd7178050b5e05a7';

/// See also [analyticsEnabled].
@ProviderFor(analyticsEnabled)
final analyticsEnabledProvider = AutoDisposeProvider<bool>.internal(
  analyticsEnabled,
  name: r'analyticsEnabledProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$analyticsEnabledHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef AnalyticsEnabledRef = AutoDisposeProviderRef<bool>;
String _$currentLanguageHash() => r'268c6e31819dfbabc3b9f46da5dfe919d1f42dbd';

/// See also [currentLanguage].
@ProviderFor(currentLanguage)
final currentLanguageProvider = AutoDisposeProvider<String>.internal(
  currentLanguage,
  name: r'currentLanguageProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentLanguageHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CurrentLanguageRef = AutoDisposeProviderRef<String>;
String _$biometricAuthEnabledHash() =>
    r'cb3c7beb2c06c01dd26637650254fb0b8751f395';

/// See also [biometricAuthEnabled].
@ProviderFor(biometricAuthEnabled)
final biometricAuthEnabledProvider = AutoDisposeProvider<bool>.internal(
  biometricAuthEnabled,
  name: r'biometricAuthEnabledProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$biometricAuthEnabledHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef BiometricAuthEnabledRef = AutoDisposeProviderRef<bool>;
String _$appSettingsNotifierHash() =>
    r'b239bb58660743b59efbd77fc7a69a48118255ee';

/// See also [AppSettingsNotifier].
@ProviderFor(AppSettingsNotifier)
final appSettingsNotifierProvider = AutoDisposeAsyncNotifierProvider<
    AppSettingsNotifier, AppSettingsState>.internal(
  AppSettingsNotifier.new,
  name: r'appSettingsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$appSettingsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AppSettingsNotifier = AutoDisposeAsyncNotifier<AppSettingsState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
