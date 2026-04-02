// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friends_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$userFriendsHash() => r'778ea8dac9bb7e4214fec2ba55fe420ade590f5e';

/// See also [userFriends].
@ProviderFor(userFriends)
final userFriendsProvider =
    AutoDisposeProvider<List<Map<String, dynamic>>>.internal(
  userFriends,
  name: r'userFriendsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$userFriendsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef UserFriendsRef = AutoDisposeProviderRef<List<Map<String, dynamic>>>;
String _$pendingFriendRequestsHash() =>
    r'6f4cc839e5ae7e8634b38f48b38e61d556266aba';

/// See also [pendingFriendRequests].
@ProviderFor(pendingFriendRequests)
final pendingFriendRequestsProvider =
    AutoDisposeFutureProvider<List<Map<String, dynamic>>>.internal(
  pendingFriendRequests,
  name: r'pendingFriendRequestsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$pendingFriendRequestsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef PendingFriendRequestsRef
    = AutoDisposeFutureProviderRef<List<Map<String, dynamic>>>;
String _$sentFriendRequestsHash() =>
    r'c3546dd43ee2a7856a8c9988cb2d0c2325941d61';

/// See also [sentFriendRequests].
@ProviderFor(sentFriendRequests)
final sentFriendRequestsProvider =
    AutoDisposeProvider<List<Map<String, dynamic>>>.internal(
  sentFriendRequests,
  name: r'sentFriendRequestsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$sentFriendRequestsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef SentFriendRequestsRef
    = AutoDisposeProviderRef<List<Map<String, dynamic>>>;
String _$friendSuggestionsHash() => r'755bcb837dac900c949637b7339b4d133691980a';

/// See also [friendSuggestions].
@ProviderFor(friendSuggestions)
final friendSuggestionsProvider =
    AutoDisposeProvider<List<Map<String, dynamic>>>.internal(
  friendSuggestions,
  name: r'friendSuggestionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$friendSuggestionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef FriendSuggestionsRef
    = AutoDisposeProviderRef<List<Map<String, dynamic>>>;
String _$isFriendsLoadingHash() => r'5861f219479dfd8cd05d4ec192a94f0091b70386';

/// See also [isFriendsLoading].
@ProviderFor(isFriendsLoading)
final isFriendsLoadingProvider = AutoDisposeProvider<bool>.internal(
  isFriendsLoading,
  name: r'isFriendsLoadingProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$isFriendsLoadingHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef IsFriendsLoadingRef = AutoDisposeProviderRef<bool>;
String _$friendsNotifierHash() => r'2abedfba963beee483c45239f1a0c15cd0da08c2';

/// See also [FriendsNotifier].
@ProviderFor(FriendsNotifier)
final friendsNotifierProvider =
    AutoDisposeAsyncNotifierProvider<FriendsNotifier, FriendsState>.internal(
  FriendsNotifier.new,
  name: r'friendsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$friendsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$FriendsNotifier = AutoDisposeAsyncNotifier<FriendsState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
