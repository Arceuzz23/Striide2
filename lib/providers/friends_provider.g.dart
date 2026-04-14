// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friends_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FriendsNotifier)
final friendsProvider = FriendsNotifierProvider._();

final class FriendsNotifierProvider
    extends $AsyncNotifierProvider<FriendsNotifier, FriendsState> {
  FriendsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'friendsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$friendsNotifierHash();

  @$internal
  @override
  FriendsNotifier create() => FriendsNotifier();
}

String _$friendsNotifierHash() => r'19615740222c987fe1df1b68a635efb2052a069f';

abstract class _$FriendsNotifier extends $AsyncNotifier<FriendsState> {
  FutureOr<FriendsState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<FriendsState>, FriendsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<FriendsState>, FriendsState>,
              AsyncValue<FriendsState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(userFriends)
final userFriendsProvider = UserFriendsProvider._();

final class UserFriendsProvider
    extends
        $FunctionalProvider<
          List<Map<String, dynamic>>,
          List<Map<String, dynamic>>,
          List<Map<String, dynamic>>
        >
    with $Provider<List<Map<String, dynamic>>> {
  UserFriendsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userFriendsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userFriendsHash();

  @$internal
  @override
  $ProviderElement<List<Map<String, dynamic>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<Map<String, dynamic>> create(Ref ref) {
    return userFriends(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Map<String, dynamic>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Map<String, dynamic>>>(value),
    );
  }
}

String _$userFriendsHash() => r'38e283485b88a794c496a4c2bc7fe1c55b1f8a40';

@ProviderFor(pendingFriendRequests)
final pendingFriendRequestsProvider = PendingFriendRequestsProvider._();

final class PendingFriendRequestsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Map<String, dynamic>>>,
          List<Map<String, dynamic>>,
          FutureOr<List<Map<String, dynamic>>>
        >
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  PendingFriendRequestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pendingFriendRequestsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingFriendRequestsHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return pendingFriendRequests(ref);
  }
}

String _$pendingFriendRequestsHash() =>
    r'445d82cb691e38caede2f27dde8202ce3df61e7c';

@ProviderFor(sentFriendRequests)
final sentFriendRequestsProvider = SentFriendRequestsProvider._();

final class SentFriendRequestsProvider
    extends
        $FunctionalProvider<
          List<Map<String, dynamic>>,
          List<Map<String, dynamic>>,
          List<Map<String, dynamic>>
        >
    with $Provider<List<Map<String, dynamic>>> {
  SentFriendRequestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sentFriendRequestsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sentFriendRequestsHash();

  @$internal
  @override
  $ProviderElement<List<Map<String, dynamic>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<Map<String, dynamic>> create(Ref ref) {
    return sentFriendRequests(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Map<String, dynamic>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Map<String, dynamic>>>(value),
    );
  }
}

String _$sentFriendRequestsHash() =>
    r'eea98e78223792b26d6bac3c4667003bd7bcb665';

@ProviderFor(friendSuggestions)
final friendSuggestionsProvider = FriendSuggestionsProvider._();

final class FriendSuggestionsProvider
    extends
        $FunctionalProvider<
          List<Map<String, dynamic>>,
          List<Map<String, dynamic>>,
          List<Map<String, dynamic>>
        >
    with $Provider<List<Map<String, dynamic>>> {
  FriendSuggestionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'friendSuggestionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$friendSuggestionsHash();

  @$internal
  @override
  $ProviderElement<List<Map<String, dynamic>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<Map<String, dynamic>> create(Ref ref) {
    return friendSuggestions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Map<String, dynamic>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Map<String, dynamic>>>(value),
    );
  }
}

String _$friendSuggestionsHash() => r'bbae26fbe07da8833b5f9e59e4f9dac47122b6fb';

@ProviderFor(isFriendsLoading)
final isFriendsLoadingProvider = IsFriendsLoadingProvider._();

final class IsFriendsLoadingProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  IsFriendsLoadingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isFriendsLoadingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isFriendsLoadingHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isFriendsLoading(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isFriendsLoadingHash() => r'08ced58be036954c8fb5bc48c8c140d0b04e1266';
