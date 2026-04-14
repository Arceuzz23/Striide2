// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UserProfileNotifier)
final userProfileProvider = UserProfileNotifierProvider._();

final class UserProfileNotifierProvider
    extends $AsyncNotifierProvider<UserProfileNotifier, UserProfileState> {
  UserProfileNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userProfileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userProfileNotifierHash();

  @$internal
  @override
  UserProfileNotifier create() => UserProfileNotifier();
}

String _$userProfileNotifierHash() =>
    r'4351c98cbdd4b07e6e4eeee6da9e76db167808a3';

abstract class _$UserProfileNotifier extends $AsyncNotifier<UserProfileState> {
  FutureOr<UserProfileState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<UserProfileState>, UserProfileState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<UserProfileState>, UserProfileState>,
              AsyncValue<UserProfileState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(currentUserProfile)
final currentUserProfileProvider = CurrentUserProfileProvider._();

final class CurrentUserProfileProvider
    extends $FunctionalProvider<ProfileModel?, ProfileModel?, ProfileModel?>
    with $Provider<ProfileModel?> {
  CurrentUserProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentUserProfileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentUserProfileHash();

  @$internal
  @override
  $ProviderElement<ProfileModel?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ProfileModel? create(Ref ref) {
    return currentUserProfile(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProfileModel? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProfileModel?>(value),
    );
  }
}

String _$currentUserProfileHash() =>
    r'22f9a078a92bd283993427deb37a263d33a4b8e7';

@ProviderFor(isProfileLoading)
final isProfileLoadingProvider = IsProfileLoadingProvider._();

final class IsProfileLoadingProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  IsProfileLoadingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isProfileLoadingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isProfileLoadingHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isProfileLoading(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isProfileLoadingHash() => r'56c3a75cbd2aca050c19fef3814a2dc81ae8f691';

@ProviderFor(isProfileUpdating)
final isProfileUpdatingProvider = IsProfileUpdatingProvider._();

final class IsProfileUpdatingProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  IsProfileUpdatingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isProfileUpdatingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isProfileUpdatingHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isProfileUpdating(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isProfileUpdatingHash() => r'3b0bd1629cd827fd2de39274c0b00afc8f753a17';

@ProviderFor(profileError)
final profileErrorProvider = ProfileErrorProvider._();

final class ProfileErrorProvider
    extends $FunctionalProvider<String?, String?, String?>
    with $Provider<String?> {
  ProfileErrorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileErrorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileErrorHash();

  @$internal
  @override
  $ProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String? create(Ref ref) {
    return profileError(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$profileErrorHash() => r'd91483649e31baaa538da7d5852b0f9116181f8b';
