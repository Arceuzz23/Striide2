// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$currentUserProfileHash() =>
    r'ca1b86bbac7016920db2799de403f5c17f9dbdc8';

/// See also [currentUserProfile].
@ProviderFor(currentUserProfile)
final currentUserProfileProvider = AutoDisposeProvider<ProfileModel?>.internal(
  currentUserProfile,
  name: r'currentUserProfileProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentUserProfileHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CurrentUserProfileRef = AutoDisposeProviderRef<ProfileModel?>;
String _$isProfileLoadingHash() => r'cab98b1a308c84bbbf48d48cb8065bfe53b01a46';

/// See also [isProfileLoading].
@ProviderFor(isProfileLoading)
final isProfileLoadingProvider = AutoDisposeProvider<bool>.internal(
  isProfileLoading,
  name: r'isProfileLoadingProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$isProfileLoadingHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef IsProfileLoadingRef = AutoDisposeProviderRef<bool>;
String _$isProfileUpdatingHash() => r'ad81815987d0d412fb5a4df1bec48d50c43f6312';

/// See also [isProfileUpdating].
@ProviderFor(isProfileUpdating)
final isProfileUpdatingProvider = AutoDisposeProvider<bool>.internal(
  isProfileUpdating,
  name: r'isProfileUpdatingProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$isProfileUpdatingHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef IsProfileUpdatingRef = AutoDisposeProviderRef<bool>;
String _$profileErrorHash() => r'fa5f79f750dd551cb7acbc735578ca8564af74e4';

/// See also [profileError].
@ProviderFor(profileError)
final profileErrorProvider = AutoDisposeProvider<String?>.internal(
  profileError,
  name: r'profileErrorProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$profileErrorHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef ProfileErrorRef = AutoDisposeProviderRef<String?>;
String _$userProfileNotifierHash() =>
    r'18fc659dd8a2559aef91b17b70263d2483f16538';

/// See also [UserProfileNotifier].
@ProviderFor(UserProfileNotifier)
final userProfileNotifierProvider = AutoDisposeAsyncNotifierProvider<
    UserProfileNotifier, UserProfileState>.internal(
  UserProfileNotifier.new,
  name: r'userProfileNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$userProfileNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$UserProfileNotifier = AutoDisposeAsyncNotifier<UserProfileState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
