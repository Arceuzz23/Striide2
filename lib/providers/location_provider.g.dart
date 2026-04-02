// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$currentPositionHash() => r'a1fafd93e95a1df13d1739f6d0f44d4e42131627';

/// See also [currentPosition].
@ProviderFor(currentPosition)
final currentPositionProvider = AutoDisposeProvider<gl.Position?>.internal(
  currentPosition,
  name: r'currentPositionProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentPositionHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CurrentPositionRef = AutoDisposeProviderRef<gl.Position?>;
String _$currentMapPositionHash() =>
    r'ef9a32bb727dcfc88826f0221e80ab2e59a44d3d';

/// See also [currentMapPosition].
@ProviderFor(currentMapPosition)
final currentMapPositionProvider = AutoDisposeProvider<mp.Position?>.internal(
  currentMapPosition,
  name: r'currentMapPositionProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentMapPositionHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CurrentMapPositionRef = AutoDisposeProviderRef<mp.Position?>;
String _$currentAddressHash() => r'dd1983a6f9bc0c0d7e81de0ea511c47e56d7be70';

/// See also [currentAddress].
@ProviderFor(currentAddress)
final currentAddressProvider = AutoDisposeProvider<String?>.internal(
  currentAddress,
  name: r'currentAddressProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentAddressHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CurrentAddressRef = AutoDisposeProviderRef<String?>;
String _$hasLocationPermissionHash() =>
    r'bcc472a77760aeeee8c0b124bdd952b1cbad1794';

/// See also [hasLocationPermission].
@ProviderFor(hasLocationPermission)
final hasLocationPermissionProvider = AutoDisposeProvider<bool>.internal(
  hasLocationPermission,
  name: r'hasLocationPermissionProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$hasLocationPermissionHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef HasLocationPermissionRef = AutoDisposeProviderRef<bool>;
String _$isLocationLoadingHash() => r'4b443d0bbc99177bcfab6a809c677541baa5a93f';

/// See also [isLocationLoading].
@ProviderFor(isLocationLoading)
final isLocationLoadingProvider = AutoDisposeProvider<bool>.internal(
  isLocationLoading,
  name: r'isLocationLoadingProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$isLocationLoadingHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef IsLocationLoadingRef = AutoDisposeProviderRef<bool>;
String _$locationNotifierHash() => r'211c4be90e3065265615910ba6758705d3c1baa6';

/// See also [LocationNotifier].
@ProviderFor(LocationNotifier)
final locationNotifierProvider =
    AutoDisposeAsyncNotifierProvider<LocationNotifier, LocationState>.internal(
  LocationNotifier.new,
  name: r'locationNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$locationNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LocationNotifier = AutoDisposeAsyncNotifier<LocationState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
