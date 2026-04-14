// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LocationNotifier)
final locationProvider = LocationNotifierProvider._();

final class LocationNotifierProvider
    extends $AsyncNotifierProvider<LocationNotifier, LocationState> {
  LocationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'locationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$locationNotifierHash();

  @$internal
  @override
  LocationNotifier create() => LocationNotifier();
}

String _$locationNotifierHash() => r'ea6dcd1cbc0f58ca90035c27ede699fb3f70c0e6';

abstract class _$LocationNotifier extends $AsyncNotifier<LocationState> {
  FutureOr<LocationState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<LocationState>, LocationState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<LocationState>, LocationState>,
              AsyncValue<LocationState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(currentPosition)
final currentPositionProvider = CurrentPositionProvider._();

final class CurrentPositionProvider
    extends $FunctionalProvider<gl.Position?, gl.Position?, gl.Position?>
    with $Provider<gl.Position?> {
  CurrentPositionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentPositionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentPositionHash();

  @$internal
  @override
  $ProviderElement<gl.Position?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  gl.Position? create(Ref ref) {
    return currentPosition(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(gl.Position? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<gl.Position?>(value),
    );
  }
}

String _$currentPositionHash() => r'c01e2aa28e984b2c54287e8422edef1fb48684ed';

@ProviderFor(currentMapPosition)
final currentMapPositionProvider = CurrentMapPositionProvider._();

final class CurrentMapPositionProvider
    extends $FunctionalProvider<mp.Position?, mp.Position?, mp.Position?>
    with $Provider<mp.Position?> {
  CurrentMapPositionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentMapPositionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentMapPositionHash();

  @$internal
  @override
  $ProviderElement<mp.Position?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  mp.Position? create(Ref ref) {
    return currentMapPosition(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(mp.Position? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<mp.Position?>(value),
    );
  }
}

String _$currentMapPositionHash() =>
    r'f6d1614b29beedc6141fad415a02f4b3bf829bb0';

@ProviderFor(currentAddress)
final currentAddressProvider = CurrentAddressProvider._();

final class CurrentAddressProvider
    extends $FunctionalProvider<String?, String?, String?>
    with $Provider<String?> {
  CurrentAddressProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentAddressProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentAddressHash();

  @$internal
  @override
  $ProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String? create(Ref ref) {
    return currentAddress(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$currentAddressHash() => r'd9490b0766d125972086b82fc4fa0fcf65f6c15b';

@ProviderFor(hasLocationPermission)
final hasLocationPermissionProvider = HasLocationPermissionProvider._();

final class HasLocationPermissionProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  HasLocationPermissionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hasLocationPermissionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hasLocationPermissionHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return hasLocationPermission(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$hasLocationPermissionHash() =>
    r'899a1e680288bdc5dd1e2b4c1bf0e9a8b404eafd';

@ProviderFor(isLocationLoading)
final isLocationLoadingProvider = IsLocationLoadingProvider._();

final class IsLocationLoadingProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  IsLocationLoadingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isLocationLoadingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isLocationLoadingHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isLocationLoading(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isLocationLoadingHash() => r'ce195a823e5e7d07a27de91edfb4724bc9099a0f';
