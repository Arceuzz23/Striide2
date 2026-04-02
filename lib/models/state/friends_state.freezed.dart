// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'friends_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FriendsState _$FriendsStateFromJson(Map<String, dynamic> json) {
  return _FriendsState.fromJson(json);
}

/// @nodoc
mixin _$FriendsState {
  List<Map<String, dynamic>> get friends => throw _privateConstructorUsedError;
  List<Map<String, dynamic>> get pendingRequests =>
      throw _privateConstructorUsedError;
  List<Map<String, dynamic>> get sentRequests =>
      throw _privateConstructorUsedError;
  List<Map<String, dynamic>> get suggestions =>
      throw _privateConstructorUsedError;
  List<Map<String, dynamic>> get mutualFriends =>
      throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isLoadingSuggestions => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  DateTime? get lastUpdated => throw _privateConstructorUsedError;
  Map<String, String> get relationshipCache =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FriendsStateCopyWith<FriendsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FriendsStateCopyWith<$Res> {
  factory $FriendsStateCopyWith(
          FriendsState value, $Res Function(FriendsState) then) =
      _$FriendsStateCopyWithImpl<$Res, FriendsState>;
  @useResult
  $Res call(
      {List<Map<String, dynamic>> friends,
      List<Map<String, dynamic>> pendingRequests,
      List<Map<String, dynamic>> sentRequests,
      List<Map<String, dynamic>> suggestions,
      List<Map<String, dynamic>> mutualFriends,
      bool isLoading,
      bool isLoadingSuggestions,
      String? error,
      DateTime? lastUpdated,
      Map<String, String> relationshipCache});
}

/// @nodoc
class _$FriendsStateCopyWithImpl<$Res, $Val extends FriendsState>
    implements $FriendsStateCopyWith<$Res> {
  _$FriendsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? friends = null,
    Object? pendingRequests = null,
    Object? sentRequests = null,
    Object? suggestions = null,
    Object? mutualFriends = null,
    Object? isLoading = null,
    Object? isLoadingSuggestions = null,
    Object? error = freezed,
    Object? lastUpdated = freezed,
    Object? relationshipCache = null,
  }) {
    return _then(_value.copyWith(
      friends: null == friends
          ? _value.friends
          : friends // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      pendingRequests: null == pendingRequests
          ? _value.pendingRequests
          : pendingRequests // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      sentRequests: null == sentRequests
          ? _value.sentRequests
          : sentRequests // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      suggestions: null == suggestions
          ? _value.suggestions
          : suggestions // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      mutualFriends: null == mutualFriends
          ? _value.mutualFriends
          : mutualFriends // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingSuggestions: null == isLoadingSuggestions
          ? _value.isLoadingSuggestions
          : isLoadingSuggestions // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      relationshipCache: null == relationshipCache
          ? _value.relationshipCache
          : relationshipCache // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FriendsStateImplCopyWith<$Res>
    implements $FriendsStateCopyWith<$Res> {
  factory _$$FriendsStateImplCopyWith(
          _$FriendsStateImpl value, $Res Function(_$FriendsStateImpl) then) =
      __$$FriendsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<Map<String, dynamic>> friends,
      List<Map<String, dynamic>> pendingRequests,
      List<Map<String, dynamic>> sentRequests,
      List<Map<String, dynamic>> suggestions,
      List<Map<String, dynamic>> mutualFriends,
      bool isLoading,
      bool isLoadingSuggestions,
      String? error,
      DateTime? lastUpdated,
      Map<String, String> relationshipCache});
}

/// @nodoc
class __$$FriendsStateImplCopyWithImpl<$Res>
    extends _$FriendsStateCopyWithImpl<$Res, _$FriendsStateImpl>
    implements _$$FriendsStateImplCopyWith<$Res> {
  __$$FriendsStateImplCopyWithImpl(
      _$FriendsStateImpl _value, $Res Function(_$FriendsStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? friends = null,
    Object? pendingRequests = null,
    Object? sentRequests = null,
    Object? suggestions = null,
    Object? mutualFriends = null,
    Object? isLoading = null,
    Object? isLoadingSuggestions = null,
    Object? error = freezed,
    Object? lastUpdated = freezed,
    Object? relationshipCache = null,
  }) {
    return _then(_$FriendsStateImpl(
      friends: null == friends
          ? _value._friends
          : friends // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      pendingRequests: null == pendingRequests
          ? _value._pendingRequests
          : pendingRequests // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      sentRequests: null == sentRequests
          ? _value._sentRequests
          : sentRequests // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      suggestions: null == suggestions
          ? _value._suggestions
          : suggestions // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      mutualFriends: null == mutualFriends
          ? _value._mutualFriends
          : mutualFriends // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingSuggestions: null == isLoadingSuggestions
          ? _value.isLoadingSuggestions
          : isLoadingSuggestions // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      relationshipCache: null == relationshipCache
          ? _value._relationshipCache
          : relationshipCache // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FriendsStateImpl implements _FriendsState {
  const _$FriendsStateImpl(
      {final List<Map<String, dynamic>> friends = const [],
      final List<Map<String, dynamic>> pendingRequests = const [],
      final List<Map<String, dynamic>> sentRequests = const [],
      final List<Map<String, dynamic>> suggestions = const [],
      final List<Map<String, dynamic>> mutualFriends = const [],
      this.isLoading = false,
      this.isLoadingSuggestions = false,
      this.error = null,
      this.lastUpdated = null,
      final Map<String, String> relationshipCache = const {}})
      : _friends = friends,
        _pendingRequests = pendingRequests,
        _sentRequests = sentRequests,
        _suggestions = suggestions,
        _mutualFriends = mutualFriends,
        _relationshipCache = relationshipCache;

  factory _$FriendsStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$FriendsStateImplFromJson(json);

  final List<Map<String, dynamic>> _friends;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get friends {
    if (_friends is EqualUnmodifiableListView) return _friends;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_friends);
  }

  final List<Map<String, dynamic>> _pendingRequests;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get pendingRequests {
    if (_pendingRequests is EqualUnmodifiableListView) return _pendingRequests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pendingRequests);
  }

  final List<Map<String, dynamic>> _sentRequests;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get sentRequests {
    if (_sentRequests is EqualUnmodifiableListView) return _sentRequests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sentRequests);
  }

  final List<Map<String, dynamic>> _suggestions;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get suggestions {
    if (_suggestions is EqualUnmodifiableListView) return _suggestions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_suggestions);
  }

  final List<Map<String, dynamic>> _mutualFriends;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get mutualFriends {
    if (_mutualFriends is EqualUnmodifiableListView) return _mutualFriends;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mutualFriends);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isLoadingSuggestions;
  @override
  @JsonKey()
  final String? error;
  @override
  @JsonKey()
  final DateTime? lastUpdated;
  final Map<String, String> _relationshipCache;
  @override
  @JsonKey()
  Map<String, String> get relationshipCache {
    if (_relationshipCache is EqualUnmodifiableMapView)
      return _relationshipCache;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_relationshipCache);
  }

  @override
  String toString() {
    return 'FriendsState(friends: $friends, pendingRequests: $pendingRequests, sentRequests: $sentRequests, suggestions: $suggestions, mutualFriends: $mutualFriends, isLoading: $isLoading, isLoadingSuggestions: $isLoadingSuggestions, error: $error, lastUpdated: $lastUpdated, relationshipCache: $relationshipCache)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FriendsStateImpl &&
            const DeepCollectionEquality().equals(other._friends, _friends) &&
            const DeepCollectionEquality()
                .equals(other._pendingRequests, _pendingRequests) &&
            const DeepCollectionEquality()
                .equals(other._sentRequests, _sentRequests) &&
            const DeepCollectionEquality()
                .equals(other._suggestions, _suggestions) &&
            const DeepCollectionEquality()
                .equals(other._mutualFriends, _mutualFriends) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isLoadingSuggestions, isLoadingSuggestions) ||
                other.isLoadingSuggestions == isLoadingSuggestions) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            const DeepCollectionEquality()
                .equals(other._relationshipCache, _relationshipCache));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_friends),
      const DeepCollectionEquality().hash(_pendingRequests),
      const DeepCollectionEquality().hash(_sentRequests),
      const DeepCollectionEquality().hash(_suggestions),
      const DeepCollectionEquality().hash(_mutualFriends),
      isLoading,
      isLoadingSuggestions,
      error,
      lastUpdated,
      const DeepCollectionEquality().hash(_relationshipCache));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FriendsStateImplCopyWith<_$FriendsStateImpl> get copyWith =>
      __$$FriendsStateImplCopyWithImpl<_$FriendsStateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FriendsStateImplToJson(
      this,
    );
  }
}

abstract class _FriendsState implements FriendsState {
  const factory _FriendsState(
      {final List<Map<String, dynamic>> friends,
      final List<Map<String, dynamic>> pendingRequests,
      final List<Map<String, dynamic>> sentRequests,
      final List<Map<String, dynamic>> suggestions,
      final List<Map<String, dynamic>> mutualFriends,
      final bool isLoading,
      final bool isLoadingSuggestions,
      final String? error,
      final DateTime? lastUpdated,
      final Map<String, String> relationshipCache}) = _$FriendsStateImpl;

  factory _FriendsState.fromJson(Map<String, dynamic> json) =
      _$FriendsStateImpl.fromJson;

  @override
  List<Map<String, dynamic>> get friends;
  @override
  List<Map<String, dynamic>> get pendingRequests;
  @override
  List<Map<String, dynamic>> get sentRequests;
  @override
  List<Map<String, dynamic>> get suggestions;
  @override
  List<Map<String, dynamic>> get mutualFriends;
  @override
  bool get isLoading;
  @override
  bool get isLoadingSuggestions;
  @override
  String? get error;
  @override
  DateTime? get lastUpdated;
  @override
  Map<String, String> get relationshipCache;
  @override
  @JsonKey(ignore: true)
  _$$FriendsStateImplCopyWith<_$FriendsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$FriendsEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() loadSuggestions,
    required TResult Function(String userId) sendRequest,
    required TResult Function(String requestId) acceptRequest,
    required TResult Function(String requestId) declineRequest,
    required TResult Function(String requestId) cancelRequest,
    required TResult Function(String friendId) removeFriend,
    required TResult Function(String userId) loadMutualFriends,
    required TResult Function() refresh,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? loadSuggestions,
    TResult? Function(String userId)? sendRequest,
    TResult? Function(String requestId)? acceptRequest,
    TResult? Function(String requestId)? declineRequest,
    TResult? Function(String requestId)? cancelRequest,
    TResult? Function(String friendId)? removeFriend,
    TResult? Function(String userId)? loadMutualFriends,
    TResult? Function()? refresh,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? loadSuggestions,
    TResult Function(String userId)? sendRequest,
    TResult Function(String requestId)? acceptRequest,
    TResult Function(String requestId)? declineRequest,
    TResult Function(String requestId)? cancelRequest,
    TResult Function(String friendId)? removeFriend,
    TResult Function(String userId)? loadMutualFriends,
    TResult Function()? refresh,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadFriendsEvent value) load,
    required TResult Function(LoadSuggestionsEvent value) loadSuggestions,
    required TResult Function(SendRequestEvent value) sendRequest,
    required TResult Function(AcceptRequestEvent value) acceptRequest,
    required TResult Function(DeclineRequestEvent value) declineRequest,
    required TResult Function(CancelRequestEvent value) cancelRequest,
    required TResult Function(RemoveFriendEvent value) removeFriend,
    required TResult Function(LoadMutualFriendsEvent value) loadMutualFriends,
    required TResult Function(RefreshFriendsEvent value) refresh,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadFriendsEvent value)? load,
    TResult? Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult? Function(SendRequestEvent value)? sendRequest,
    TResult? Function(AcceptRequestEvent value)? acceptRequest,
    TResult? Function(DeclineRequestEvent value)? declineRequest,
    TResult? Function(CancelRequestEvent value)? cancelRequest,
    TResult? Function(RemoveFriendEvent value)? removeFriend,
    TResult? Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult? Function(RefreshFriendsEvent value)? refresh,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadFriendsEvent value)? load,
    TResult Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult Function(SendRequestEvent value)? sendRequest,
    TResult Function(AcceptRequestEvent value)? acceptRequest,
    TResult Function(DeclineRequestEvent value)? declineRequest,
    TResult Function(CancelRequestEvent value)? cancelRequest,
    TResult Function(RemoveFriendEvent value)? removeFriend,
    TResult Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult Function(RefreshFriendsEvent value)? refresh,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FriendsEventCopyWith<$Res> {
  factory $FriendsEventCopyWith(
          FriendsEvent value, $Res Function(FriendsEvent) then) =
      _$FriendsEventCopyWithImpl<$Res, FriendsEvent>;
}

/// @nodoc
class _$FriendsEventCopyWithImpl<$Res, $Val extends FriendsEvent>
    implements $FriendsEventCopyWith<$Res> {
  _$FriendsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$LoadFriendsEventImplCopyWith<$Res> {
  factory _$$LoadFriendsEventImplCopyWith(_$LoadFriendsEventImpl value,
          $Res Function(_$LoadFriendsEventImpl) then) =
      __$$LoadFriendsEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadFriendsEventImplCopyWithImpl<$Res>
    extends _$FriendsEventCopyWithImpl<$Res, _$LoadFriendsEventImpl>
    implements _$$LoadFriendsEventImplCopyWith<$Res> {
  __$$LoadFriendsEventImplCopyWithImpl(_$LoadFriendsEventImpl _value,
      $Res Function(_$LoadFriendsEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadFriendsEventImpl implements LoadFriendsEvent {
  const _$LoadFriendsEventImpl();

  @override
  String toString() {
    return 'FriendsEvent.load()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadFriendsEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() loadSuggestions,
    required TResult Function(String userId) sendRequest,
    required TResult Function(String requestId) acceptRequest,
    required TResult Function(String requestId) declineRequest,
    required TResult Function(String requestId) cancelRequest,
    required TResult Function(String friendId) removeFriend,
    required TResult Function(String userId) loadMutualFriends,
    required TResult Function() refresh,
  }) {
    return load();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? loadSuggestions,
    TResult? Function(String userId)? sendRequest,
    TResult? Function(String requestId)? acceptRequest,
    TResult? Function(String requestId)? declineRequest,
    TResult? Function(String requestId)? cancelRequest,
    TResult? Function(String friendId)? removeFriend,
    TResult? Function(String userId)? loadMutualFriends,
    TResult? Function()? refresh,
  }) {
    return load?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? loadSuggestions,
    TResult Function(String userId)? sendRequest,
    TResult Function(String requestId)? acceptRequest,
    TResult Function(String requestId)? declineRequest,
    TResult Function(String requestId)? cancelRequest,
    TResult Function(String friendId)? removeFriend,
    TResult Function(String userId)? loadMutualFriends,
    TResult Function()? refresh,
    required TResult orElse(),
  }) {
    if (load != null) {
      return load();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadFriendsEvent value) load,
    required TResult Function(LoadSuggestionsEvent value) loadSuggestions,
    required TResult Function(SendRequestEvent value) sendRequest,
    required TResult Function(AcceptRequestEvent value) acceptRequest,
    required TResult Function(DeclineRequestEvent value) declineRequest,
    required TResult Function(CancelRequestEvent value) cancelRequest,
    required TResult Function(RemoveFriendEvent value) removeFriend,
    required TResult Function(LoadMutualFriendsEvent value) loadMutualFriends,
    required TResult Function(RefreshFriendsEvent value) refresh,
  }) {
    return load(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadFriendsEvent value)? load,
    TResult? Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult? Function(SendRequestEvent value)? sendRequest,
    TResult? Function(AcceptRequestEvent value)? acceptRequest,
    TResult? Function(DeclineRequestEvent value)? declineRequest,
    TResult? Function(CancelRequestEvent value)? cancelRequest,
    TResult? Function(RemoveFriendEvent value)? removeFriend,
    TResult? Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult? Function(RefreshFriendsEvent value)? refresh,
  }) {
    return load?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadFriendsEvent value)? load,
    TResult Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult Function(SendRequestEvent value)? sendRequest,
    TResult Function(AcceptRequestEvent value)? acceptRequest,
    TResult Function(DeclineRequestEvent value)? declineRequest,
    TResult Function(CancelRequestEvent value)? cancelRequest,
    TResult Function(RemoveFriendEvent value)? removeFriend,
    TResult Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult Function(RefreshFriendsEvent value)? refresh,
    required TResult orElse(),
  }) {
    if (load != null) {
      return load(this);
    }
    return orElse();
  }
}

abstract class LoadFriendsEvent implements FriendsEvent {
  const factory LoadFriendsEvent() = _$LoadFriendsEventImpl;
}

/// @nodoc
abstract class _$$LoadSuggestionsEventImplCopyWith<$Res> {
  factory _$$LoadSuggestionsEventImplCopyWith(_$LoadSuggestionsEventImpl value,
          $Res Function(_$LoadSuggestionsEventImpl) then) =
      __$$LoadSuggestionsEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadSuggestionsEventImplCopyWithImpl<$Res>
    extends _$FriendsEventCopyWithImpl<$Res, _$LoadSuggestionsEventImpl>
    implements _$$LoadSuggestionsEventImplCopyWith<$Res> {
  __$$LoadSuggestionsEventImplCopyWithImpl(_$LoadSuggestionsEventImpl _value,
      $Res Function(_$LoadSuggestionsEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadSuggestionsEventImpl implements LoadSuggestionsEvent {
  const _$LoadSuggestionsEventImpl();

  @override
  String toString() {
    return 'FriendsEvent.loadSuggestions()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadSuggestionsEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() loadSuggestions,
    required TResult Function(String userId) sendRequest,
    required TResult Function(String requestId) acceptRequest,
    required TResult Function(String requestId) declineRequest,
    required TResult Function(String requestId) cancelRequest,
    required TResult Function(String friendId) removeFriend,
    required TResult Function(String userId) loadMutualFriends,
    required TResult Function() refresh,
  }) {
    return loadSuggestions();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? loadSuggestions,
    TResult? Function(String userId)? sendRequest,
    TResult? Function(String requestId)? acceptRequest,
    TResult? Function(String requestId)? declineRequest,
    TResult? Function(String requestId)? cancelRequest,
    TResult? Function(String friendId)? removeFriend,
    TResult? Function(String userId)? loadMutualFriends,
    TResult? Function()? refresh,
  }) {
    return loadSuggestions?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? loadSuggestions,
    TResult Function(String userId)? sendRequest,
    TResult Function(String requestId)? acceptRequest,
    TResult Function(String requestId)? declineRequest,
    TResult Function(String requestId)? cancelRequest,
    TResult Function(String friendId)? removeFriend,
    TResult Function(String userId)? loadMutualFriends,
    TResult Function()? refresh,
    required TResult orElse(),
  }) {
    if (loadSuggestions != null) {
      return loadSuggestions();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadFriendsEvent value) load,
    required TResult Function(LoadSuggestionsEvent value) loadSuggestions,
    required TResult Function(SendRequestEvent value) sendRequest,
    required TResult Function(AcceptRequestEvent value) acceptRequest,
    required TResult Function(DeclineRequestEvent value) declineRequest,
    required TResult Function(CancelRequestEvent value) cancelRequest,
    required TResult Function(RemoveFriendEvent value) removeFriend,
    required TResult Function(LoadMutualFriendsEvent value) loadMutualFriends,
    required TResult Function(RefreshFriendsEvent value) refresh,
  }) {
    return loadSuggestions(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadFriendsEvent value)? load,
    TResult? Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult? Function(SendRequestEvent value)? sendRequest,
    TResult? Function(AcceptRequestEvent value)? acceptRequest,
    TResult? Function(DeclineRequestEvent value)? declineRequest,
    TResult? Function(CancelRequestEvent value)? cancelRequest,
    TResult? Function(RemoveFriendEvent value)? removeFriend,
    TResult? Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult? Function(RefreshFriendsEvent value)? refresh,
  }) {
    return loadSuggestions?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadFriendsEvent value)? load,
    TResult Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult Function(SendRequestEvent value)? sendRequest,
    TResult Function(AcceptRequestEvent value)? acceptRequest,
    TResult Function(DeclineRequestEvent value)? declineRequest,
    TResult Function(CancelRequestEvent value)? cancelRequest,
    TResult Function(RemoveFriendEvent value)? removeFriend,
    TResult Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult Function(RefreshFriendsEvent value)? refresh,
    required TResult orElse(),
  }) {
    if (loadSuggestions != null) {
      return loadSuggestions(this);
    }
    return orElse();
  }
}

abstract class LoadSuggestionsEvent implements FriendsEvent {
  const factory LoadSuggestionsEvent() = _$LoadSuggestionsEventImpl;
}

/// @nodoc
abstract class _$$SendRequestEventImplCopyWith<$Res> {
  factory _$$SendRequestEventImplCopyWith(_$SendRequestEventImpl value,
          $Res Function(_$SendRequestEventImpl) then) =
      __$$SendRequestEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String userId});
}

/// @nodoc
class __$$SendRequestEventImplCopyWithImpl<$Res>
    extends _$FriendsEventCopyWithImpl<$Res, _$SendRequestEventImpl>
    implements _$$SendRequestEventImplCopyWith<$Res> {
  __$$SendRequestEventImplCopyWithImpl(_$SendRequestEventImpl _value,
      $Res Function(_$SendRequestEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
  }) {
    return _then(_$SendRequestEventImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SendRequestEventImpl implements SendRequestEvent {
  const _$SendRequestEventImpl({required this.userId});

  @override
  final String userId;

  @override
  String toString() {
    return 'FriendsEvent.sendRequest(userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendRequestEventImpl &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SendRequestEventImplCopyWith<_$SendRequestEventImpl> get copyWith =>
      __$$SendRequestEventImplCopyWithImpl<_$SendRequestEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() loadSuggestions,
    required TResult Function(String userId) sendRequest,
    required TResult Function(String requestId) acceptRequest,
    required TResult Function(String requestId) declineRequest,
    required TResult Function(String requestId) cancelRequest,
    required TResult Function(String friendId) removeFriend,
    required TResult Function(String userId) loadMutualFriends,
    required TResult Function() refresh,
  }) {
    return sendRequest(userId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? loadSuggestions,
    TResult? Function(String userId)? sendRequest,
    TResult? Function(String requestId)? acceptRequest,
    TResult? Function(String requestId)? declineRequest,
    TResult? Function(String requestId)? cancelRequest,
    TResult? Function(String friendId)? removeFriend,
    TResult? Function(String userId)? loadMutualFriends,
    TResult? Function()? refresh,
  }) {
    return sendRequest?.call(userId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? loadSuggestions,
    TResult Function(String userId)? sendRequest,
    TResult Function(String requestId)? acceptRequest,
    TResult Function(String requestId)? declineRequest,
    TResult Function(String requestId)? cancelRequest,
    TResult Function(String friendId)? removeFriend,
    TResult Function(String userId)? loadMutualFriends,
    TResult Function()? refresh,
    required TResult orElse(),
  }) {
    if (sendRequest != null) {
      return sendRequest(userId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadFriendsEvent value) load,
    required TResult Function(LoadSuggestionsEvent value) loadSuggestions,
    required TResult Function(SendRequestEvent value) sendRequest,
    required TResult Function(AcceptRequestEvent value) acceptRequest,
    required TResult Function(DeclineRequestEvent value) declineRequest,
    required TResult Function(CancelRequestEvent value) cancelRequest,
    required TResult Function(RemoveFriendEvent value) removeFriend,
    required TResult Function(LoadMutualFriendsEvent value) loadMutualFriends,
    required TResult Function(RefreshFriendsEvent value) refresh,
  }) {
    return sendRequest(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadFriendsEvent value)? load,
    TResult? Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult? Function(SendRequestEvent value)? sendRequest,
    TResult? Function(AcceptRequestEvent value)? acceptRequest,
    TResult? Function(DeclineRequestEvent value)? declineRequest,
    TResult? Function(CancelRequestEvent value)? cancelRequest,
    TResult? Function(RemoveFriendEvent value)? removeFriend,
    TResult? Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult? Function(RefreshFriendsEvent value)? refresh,
  }) {
    return sendRequest?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadFriendsEvent value)? load,
    TResult Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult Function(SendRequestEvent value)? sendRequest,
    TResult Function(AcceptRequestEvent value)? acceptRequest,
    TResult Function(DeclineRequestEvent value)? declineRequest,
    TResult Function(CancelRequestEvent value)? cancelRequest,
    TResult Function(RemoveFriendEvent value)? removeFriend,
    TResult Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult Function(RefreshFriendsEvent value)? refresh,
    required TResult orElse(),
  }) {
    if (sendRequest != null) {
      return sendRequest(this);
    }
    return orElse();
  }
}

abstract class SendRequestEvent implements FriendsEvent {
  const factory SendRequestEvent({required final String userId}) =
      _$SendRequestEventImpl;

  String get userId;
  @JsonKey(ignore: true)
  _$$SendRequestEventImplCopyWith<_$SendRequestEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AcceptRequestEventImplCopyWith<$Res> {
  factory _$$AcceptRequestEventImplCopyWith(_$AcceptRequestEventImpl value,
          $Res Function(_$AcceptRequestEventImpl) then) =
      __$$AcceptRequestEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String requestId});
}

/// @nodoc
class __$$AcceptRequestEventImplCopyWithImpl<$Res>
    extends _$FriendsEventCopyWithImpl<$Res, _$AcceptRequestEventImpl>
    implements _$$AcceptRequestEventImplCopyWith<$Res> {
  __$$AcceptRequestEventImplCopyWithImpl(_$AcceptRequestEventImpl _value,
      $Res Function(_$AcceptRequestEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = null,
  }) {
    return _then(_$AcceptRequestEventImpl(
      requestId: null == requestId
          ? _value.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$AcceptRequestEventImpl implements AcceptRequestEvent {
  const _$AcceptRequestEventImpl({required this.requestId});

  @override
  final String requestId;

  @override
  String toString() {
    return 'FriendsEvent.acceptRequest(requestId: $requestId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AcceptRequestEventImpl &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, requestId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AcceptRequestEventImplCopyWith<_$AcceptRequestEventImpl> get copyWith =>
      __$$AcceptRequestEventImplCopyWithImpl<_$AcceptRequestEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() loadSuggestions,
    required TResult Function(String userId) sendRequest,
    required TResult Function(String requestId) acceptRequest,
    required TResult Function(String requestId) declineRequest,
    required TResult Function(String requestId) cancelRequest,
    required TResult Function(String friendId) removeFriend,
    required TResult Function(String userId) loadMutualFriends,
    required TResult Function() refresh,
  }) {
    return acceptRequest(requestId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? loadSuggestions,
    TResult? Function(String userId)? sendRequest,
    TResult? Function(String requestId)? acceptRequest,
    TResult? Function(String requestId)? declineRequest,
    TResult? Function(String requestId)? cancelRequest,
    TResult? Function(String friendId)? removeFriend,
    TResult? Function(String userId)? loadMutualFriends,
    TResult? Function()? refresh,
  }) {
    return acceptRequest?.call(requestId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? loadSuggestions,
    TResult Function(String userId)? sendRequest,
    TResult Function(String requestId)? acceptRequest,
    TResult Function(String requestId)? declineRequest,
    TResult Function(String requestId)? cancelRequest,
    TResult Function(String friendId)? removeFriend,
    TResult Function(String userId)? loadMutualFriends,
    TResult Function()? refresh,
    required TResult orElse(),
  }) {
    if (acceptRequest != null) {
      return acceptRequest(requestId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadFriendsEvent value) load,
    required TResult Function(LoadSuggestionsEvent value) loadSuggestions,
    required TResult Function(SendRequestEvent value) sendRequest,
    required TResult Function(AcceptRequestEvent value) acceptRequest,
    required TResult Function(DeclineRequestEvent value) declineRequest,
    required TResult Function(CancelRequestEvent value) cancelRequest,
    required TResult Function(RemoveFriendEvent value) removeFriend,
    required TResult Function(LoadMutualFriendsEvent value) loadMutualFriends,
    required TResult Function(RefreshFriendsEvent value) refresh,
  }) {
    return acceptRequest(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadFriendsEvent value)? load,
    TResult? Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult? Function(SendRequestEvent value)? sendRequest,
    TResult? Function(AcceptRequestEvent value)? acceptRequest,
    TResult? Function(DeclineRequestEvent value)? declineRequest,
    TResult? Function(CancelRequestEvent value)? cancelRequest,
    TResult? Function(RemoveFriendEvent value)? removeFriend,
    TResult? Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult? Function(RefreshFriendsEvent value)? refresh,
  }) {
    return acceptRequest?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadFriendsEvent value)? load,
    TResult Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult Function(SendRequestEvent value)? sendRequest,
    TResult Function(AcceptRequestEvent value)? acceptRequest,
    TResult Function(DeclineRequestEvent value)? declineRequest,
    TResult Function(CancelRequestEvent value)? cancelRequest,
    TResult Function(RemoveFriendEvent value)? removeFriend,
    TResult Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult Function(RefreshFriendsEvent value)? refresh,
    required TResult orElse(),
  }) {
    if (acceptRequest != null) {
      return acceptRequest(this);
    }
    return orElse();
  }
}

abstract class AcceptRequestEvent implements FriendsEvent {
  const factory AcceptRequestEvent({required final String requestId}) =
      _$AcceptRequestEventImpl;

  String get requestId;
  @JsonKey(ignore: true)
  _$$AcceptRequestEventImplCopyWith<_$AcceptRequestEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeclineRequestEventImplCopyWith<$Res> {
  factory _$$DeclineRequestEventImplCopyWith(_$DeclineRequestEventImpl value,
          $Res Function(_$DeclineRequestEventImpl) then) =
      __$$DeclineRequestEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String requestId});
}

/// @nodoc
class __$$DeclineRequestEventImplCopyWithImpl<$Res>
    extends _$FriendsEventCopyWithImpl<$Res, _$DeclineRequestEventImpl>
    implements _$$DeclineRequestEventImplCopyWith<$Res> {
  __$$DeclineRequestEventImplCopyWithImpl(_$DeclineRequestEventImpl _value,
      $Res Function(_$DeclineRequestEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = null,
  }) {
    return _then(_$DeclineRequestEventImpl(
      requestId: null == requestId
          ? _value.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$DeclineRequestEventImpl implements DeclineRequestEvent {
  const _$DeclineRequestEventImpl({required this.requestId});

  @override
  final String requestId;

  @override
  String toString() {
    return 'FriendsEvent.declineRequest(requestId: $requestId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeclineRequestEventImpl &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, requestId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeclineRequestEventImplCopyWith<_$DeclineRequestEventImpl> get copyWith =>
      __$$DeclineRequestEventImplCopyWithImpl<_$DeclineRequestEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() loadSuggestions,
    required TResult Function(String userId) sendRequest,
    required TResult Function(String requestId) acceptRequest,
    required TResult Function(String requestId) declineRequest,
    required TResult Function(String requestId) cancelRequest,
    required TResult Function(String friendId) removeFriend,
    required TResult Function(String userId) loadMutualFriends,
    required TResult Function() refresh,
  }) {
    return declineRequest(requestId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? loadSuggestions,
    TResult? Function(String userId)? sendRequest,
    TResult? Function(String requestId)? acceptRequest,
    TResult? Function(String requestId)? declineRequest,
    TResult? Function(String requestId)? cancelRequest,
    TResult? Function(String friendId)? removeFriend,
    TResult? Function(String userId)? loadMutualFriends,
    TResult? Function()? refresh,
  }) {
    return declineRequest?.call(requestId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? loadSuggestions,
    TResult Function(String userId)? sendRequest,
    TResult Function(String requestId)? acceptRequest,
    TResult Function(String requestId)? declineRequest,
    TResult Function(String requestId)? cancelRequest,
    TResult Function(String friendId)? removeFriend,
    TResult Function(String userId)? loadMutualFriends,
    TResult Function()? refresh,
    required TResult orElse(),
  }) {
    if (declineRequest != null) {
      return declineRequest(requestId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadFriendsEvent value) load,
    required TResult Function(LoadSuggestionsEvent value) loadSuggestions,
    required TResult Function(SendRequestEvent value) sendRequest,
    required TResult Function(AcceptRequestEvent value) acceptRequest,
    required TResult Function(DeclineRequestEvent value) declineRequest,
    required TResult Function(CancelRequestEvent value) cancelRequest,
    required TResult Function(RemoveFriendEvent value) removeFriend,
    required TResult Function(LoadMutualFriendsEvent value) loadMutualFriends,
    required TResult Function(RefreshFriendsEvent value) refresh,
  }) {
    return declineRequest(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadFriendsEvent value)? load,
    TResult? Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult? Function(SendRequestEvent value)? sendRequest,
    TResult? Function(AcceptRequestEvent value)? acceptRequest,
    TResult? Function(DeclineRequestEvent value)? declineRequest,
    TResult? Function(CancelRequestEvent value)? cancelRequest,
    TResult? Function(RemoveFriendEvent value)? removeFriend,
    TResult? Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult? Function(RefreshFriendsEvent value)? refresh,
  }) {
    return declineRequest?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadFriendsEvent value)? load,
    TResult Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult Function(SendRequestEvent value)? sendRequest,
    TResult Function(AcceptRequestEvent value)? acceptRequest,
    TResult Function(DeclineRequestEvent value)? declineRequest,
    TResult Function(CancelRequestEvent value)? cancelRequest,
    TResult Function(RemoveFriendEvent value)? removeFriend,
    TResult Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult Function(RefreshFriendsEvent value)? refresh,
    required TResult orElse(),
  }) {
    if (declineRequest != null) {
      return declineRequest(this);
    }
    return orElse();
  }
}

abstract class DeclineRequestEvent implements FriendsEvent {
  const factory DeclineRequestEvent({required final String requestId}) =
      _$DeclineRequestEventImpl;

  String get requestId;
  @JsonKey(ignore: true)
  _$$DeclineRequestEventImplCopyWith<_$DeclineRequestEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CancelRequestEventImplCopyWith<$Res> {
  factory _$$CancelRequestEventImplCopyWith(_$CancelRequestEventImpl value,
          $Res Function(_$CancelRequestEventImpl) then) =
      __$$CancelRequestEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String requestId});
}

/// @nodoc
class __$$CancelRequestEventImplCopyWithImpl<$Res>
    extends _$FriendsEventCopyWithImpl<$Res, _$CancelRequestEventImpl>
    implements _$$CancelRequestEventImplCopyWith<$Res> {
  __$$CancelRequestEventImplCopyWithImpl(_$CancelRequestEventImpl _value,
      $Res Function(_$CancelRequestEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = null,
  }) {
    return _then(_$CancelRequestEventImpl(
      requestId: null == requestId
          ? _value.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$CancelRequestEventImpl implements CancelRequestEvent {
  const _$CancelRequestEventImpl({required this.requestId});

  @override
  final String requestId;

  @override
  String toString() {
    return 'FriendsEvent.cancelRequest(requestId: $requestId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CancelRequestEventImpl &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, requestId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CancelRequestEventImplCopyWith<_$CancelRequestEventImpl> get copyWith =>
      __$$CancelRequestEventImplCopyWithImpl<_$CancelRequestEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() loadSuggestions,
    required TResult Function(String userId) sendRequest,
    required TResult Function(String requestId) acceptRequest,
    required TResult Function(String requestId) declineRequest,
    required TResult Function(String requestId) cancelRequest,
    required TResult Function(String friendId) removeFriend,
    required TResult Function(String userId) loadMutualFriends,
    required TResult Function() refresh,
  }) {
    return cancelRequest(requestId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? loadSuggestions,
    TResult? Function(String userId)? sendRequest,
    TResult? Function(String requestId)? acceptRequest,
    TResult? Function(String requestId)? declineRequest,
    TResult? Function(String requestId)? cancelRequest,
    TResult? Function(String friendId)? removeFriend,
    TResult? Function(String userId)? loadMutualFriends,
    TResult? Function()? refresh,
  }) {
    return cancelRequest?.call(requestId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? loadSuggestions,
    TResult Function(String userId)? sendRequest,
    TResult Function(String requestId)? acceptRequest,
    TResult Function(String requestId)? declineRequest,
    TResult Function(String requestId)? cancelRequest,
    TResult Function(String friendId)? removeFriend,
    TResult Function(String userId)? loadMutualFriends,
    TResult Function()? refresh,
    required TResult orElse(),
  }) {
    if (cancelRequest != null) {
      return cancelRequest(requestId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadFriendsEvent value) load,
    required TResult Function(LoadSuggestionsEvent value) loadSuggestions,
    required TResult Function(SendRequestEvent value) sendRequest,
    required TResult Function(AcceptRequestEvent value) acceptRequest,
    required TResult Function(DeclineRequestEvent value) declineRequest,
    required TResult Function(CancelRequestEvent value) cancelRequest,
    required TResult Function(RemoveFriendEvent value) removeFriend,
    required TResult Function(LoadMutualFriendsEvent value) loadMutualFriends,
    required TResult Function(RefreshFriendsEvent value) refresh,
  }) {
    return cancelRequest(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadFriendsEvent value)? load,
    TResult? Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult? Function(SendRequestEvent value)? sendRequest,
    TResult? Function(AcceptRequestEvent value)? acceptRequest,
    TResult? Function(DeclineRequestEvent value)? declineRequest,
    TResult? Function(CancelRequestEvent value)? cancelRequest,
    TResult? Function(RemoveFriendEvent value)? removeFriend,
    TResult? Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult? Function(RefreshFriendsEvent value)? refresh,
  }) {
    return cancelRequest?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadFriendsEvent value)? load,
    TResult Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult Function(SendRequestEvent value)? sendRequest,
    TResult Function(AcceptRequestEvent value)? acceptRequest,
    TResult Function(DeclineRequestEvent value)? declineRequest,
    TResult Function(CancelRequestEvent value)? cancelRequest,
    TResult Function(RemoveFriendEvent value)? removeFriend,
    TResult Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult Function(RefreshFriendsEvent value)? refresh,
    required TResult orElse(),
  }) {
    if (cancelRequest != null) {
      return cancelRequest(this);
    }
    return orElse();
  }
}

abstract class CancelRequestEvent implements FriendsEvent {
  const factory CancelRequestEvent({required final String requestId}) =
      _$CancelRequestEventImpl;

  String get requestId;
  @JsonKey(ignore: true)
  _$$CancelRequestEventImplCopyWith<_$CancelRequestEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RemoveFriendEventImplCopyWith<$Res> {
  factory _$$RemoveFriendEventImplCopyWith(_$RemoveFriendEventImpl value,
          $Res Function(_$RemoveFriendEventImpl) then) =
      __$$RemoveFriendEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String friendId});
}

/// @nodoc
class __$$RemoveFriendEventImplCopyWithImpl<$Res>
    extends _$FriendsEventCopyWithImpl<$Res, _$RemoveFriendEventImpl>
    implements _$$RemoveFriendEventImplCopyWith<$Res> {
  __$$RemoveFriendEventImplCopyWithImpl(_$RemoveFriendEventImpl _value,
      $Res Function(_$RemoveFriendEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? friendId = null,
  }) {
    return _then(_$RemoveFriendEventImpl(
      friendId: null == friendId
          ? _value.friendId
          : friendId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$RemoveFriendEventImpl implements RemoveFriendEvent {
  const _$RemoveFriendEventImpl({required this.friendId});

  @override
  final String friendId;

  @override
  String toString() {
    return 'FriendsEvent.removeFriend(friendId: $friendId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RemoveFriendEventImpl &&
            (identical(other.friendId, friendId) ||
                other.friendId == friendId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, friendId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RemoveFriendEventImplCopyWith<_$RemoveFriendEventImpl> get copyWith =>
      __$$RemoveFriendEventImplCopyWithImpl<_$RemoveFriendEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() loadSuggestions,
    required TResult Function(String userId) sendRequest,
    required TResult Function(String requestId) acceptRequest,
    required TResult Function(String requestId) declineRequest,
    required TResult Function(String requestId) cancelRequest,
    required TResult Function(String friendId) removeFriend,
    required TResult Function(String userId) loadMutualFriends,
    required TResult Function() refresh,
  }) {
    return removeFriend(friendId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? loadSuggestions,
    TResult? Function(String userId)? sendRequest,
    TResult? Function(String requestId)? acceptRequest,
    TResult? Function(String requestId)? declineRequest,
    TResult? Function(String requestId)? cancelRequest,
    TResult? Function(String friendId)? removeFriend,
    TResult? Function(String userId)? loadMutualFriends,
    TResult? Function()? refresh,
  }) {
    return removeFriend?.call(friendId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? loadSuggestions,
    TResult Function(String userId)? sendRequest,
    TResult Function(String requestId)? acceptRequest,
    TResult Function(String requestId)? declineRequest,
    TResult Function(String requestId)? cancelRequest,
    TResult Function(String friendId)? removeFriend,
    TResult Function(String userId)? loadMutualFriends,
    TResult Function()? refresh,
    required TResult orElse(),
  }) {
    if (removeFriend != null) {
      return removeFriend(friendId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadFriendsEvent value) load,
    required TResult Function(LoadSuggestionsEvent value) loadSuggestions,
    required TResult Function(SendRequestEvent value) sendRequest,
    required TResult Function(AcceptRequestEvent value) acceptRequest,
    required TResult Function(DeclineRequestEvent value) declineRequest,
    required TResult Function(CancelRequestEvent value) cancelRequest,
    required TResult Function(RemoveFriendEvent value) removeFriend,
    required TResult Function(LoadMutualFriendsEvent value) loadMutualFriends,
    required TResult Function(RefreshFriendsEvent value) refresh,
  }) {
    return removeFriend(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadFriendsEvent value)? load,
    TResult? Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult? Function(SendRequestEvent value)? sendRequest,
    TResult? Function(AcceptRequestEvent value)? acceptRequest,
    TResult? Function(DeclineRequestEvent value)? declineRequest,
    TResult? Function(CancelRequestEvent value)? cancelRequest,
    TResult? Function(RemoveFriendEvent value)? removeFriend,
    TResult? Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult? Function(RefreshFriendsEvent value)? refresh,
  }) {
    return removeFriend?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadFriendsEvent value)? load,
    TResult Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult Function(SendRequestEvent value)? sendRequest,
    TResult Function(AcceptRequestEvent value)? acceptRequest,
    TResult Function(DeclineRequestEvent value)? declineRequest,
    TResult Function(CancelRequestEvent value)? cancelRequest,
    TResult Function(RemoveFriendEvent value)? removeFriend,
    TResult Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult Function(RefreshFriendsEvent value)? refresh,
    required TResult orElse(),
  }) {
    if (removeFriend != null) {
      return removeFriend(this);
    }
    return orElse();
  }
}

abstract class RemoveFriendEvent implements FriendsEvent {
  const factory RemoveFriendEvent({required final String friendId}) =
      _$RemoveFriendEventImpl;

  String get friendId;
  @JsonKey(ignore: true)
  _$$RemoveFriendEventImplCopyWith<_$RemoveFriendEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadMutualFriendsEventImplCopyWith<$Res> {
  factory _$$LoadMutualFriendsEventImplCopyWith(
          _$LoadMutualFriendsEventImpl value,
          $Res Function(_$LoadMutualFriendsEventImpl) then) =
      __$$LoadMutualFriendsEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String userId});
}

/// @nodoc
class __$$LoadMutualFriendsEventImplCopyWithImpl<$Res>
    extends _$FriendsEventCopyWithImpl<$Res, _$LoadMutualFriendsEventImpl>
    implements _$$LoadMutualFriendsEventImplCopyWith<$Res> {
  __$$LoadMutualFriendsEventImplCopyWithImpl(
      _$LoadMutualFriendsEventImpl _value,
      $Res Function(_$LoadMutualFriendsEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
  }) {
    return _then(_$LoadMutualFriendsEventImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$LoadMutualFriendsEventImpl implements LoadMutualFriendsEvent {
  const _$LoadMutualFriendsEventImpl({required this.userId});

  @override
  final String userId;

  @override
  String toString() {
    return 'FriendsEvent.loadMutualFriends(userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadMutualFriendsEventImpl &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadMutualFriendsEventImplCopyWith<_$LoadMutualFriendsEventImpl>
      get copyWith => __$$LoadMutualFriendsEventImplCopyWithImpl<
          _$LoadMutualFriendsEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() loadSuggestions,
    required TResult Function(String userId) sendRequest,
    required TResult Function(String requestId) acceptRequest,
    required TResult Function(String requestId) declineRequest,
    required TResult Function(String requestId) cancelRequest,
    required TResult Function(String friendId) removeFriend,
    required TResult Function(String userId) loadMutualFriends,
    required TResult Function() refresh,
  }) {
    return loadMutualFriends(userId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? loadSuggestions,
    TResult? Function(String userId)? sendRequest,
    TResult? Function(String requestId)? acceptRequest,
    TResult? Function(String requestId)? declineRequest,
    TResult? Function(String requestId)? cancelRequest,
    TResult? Function(String friendId)? removeFriend,
    TResult? Function(String userId)? loadMutualFriends,
    TResult? Function()? refresh,
  }) {
    return loadMutualFriends?.call(userId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? loadSuggestions,
    TResult Function(String userId)? sendRequest,
    TResult Function(String requestId)? acceptRequest,
    TResult Function(String requestId)? declineRequest,
    TResult Function(String requestId)? cancelRequest,
    TResult Function(String friendId)? removeFriend,
    TResult Function(String userId)? loadMutualFriends,
    TResult Function()? refresh,
    required TResult orElse(),
  }) {
    if (loadMutualFriends != null) {
      return loadMutualFriends(userId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadFriendsEvent value) load,
    required TResult Function(LoadSuggestionsEvent value) loadSuggestions,
    required TResult Function(SendRequestEvent value) sendRequest,
    required TResult Function(AcceptRequestEvent value) acceptRequest,
    required TResult Function(DeclineRequestEvent value) declineRequest,
    required TResult Function(CancelRequestEvent value) cancelRequest,
    required TResult Function(RemoveFriendEvent value) removeFriend,
    required TResult Function(LoadMutualFriendsEvent value) loadMutualFriends,
    required TResult Function(RefreshFriendsEvent value) refresh,
  }) {
    return loadMutualFriends(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadFriendsEvent value)? load,
    TResult? Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult? Function(SendRequestEvent value)? sendRequest,
    TResult? Function(AcceptRequestEvent value)? acceptRequest,
    TResult? Function(DeclineRequestEvent value)? declineRequest,
    TResult? Function(CancelRequestEvent value)? cancelRequest,
    TResult? Function(RemoveFriendEvent value)? removeFriend,
    TResult? Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult? Function(RefreshFriendsEvent value)? refresh,
  }) {
    return loadMutualFriends?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadFriendsEvent value)? load,
    TResult Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult Function(SendRequestEvent value)? sendRequest,
    TResult Function(AcceptRequestEvent value)? acceptRequest,
    TResult Function(DeclineRequestEvent value)? declineRequest,
    TResult Function(CancelRequestEvent value)? cancelRequest,
    TResult Function(RemoveFriendEvent value)? removeFriend,
    TResult Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult Function(RefreshFriendsEvent value)? refresh,
    required TResult orElse(),
  }) {
    if (loadMutualFriends != null) {
      return loadMutualFriends(this);
    }
    return orElse();
  }
}

abstract class LoadMutualFriendsEvent implements FriendsEvent {
  const factory LoadMutualFriendsEvent({required final String userId}) =
      _$LoadMutualFriendsEventImpl;

  String get userId;
  @JsonKey(ignore: true)
  _$$LoadMutualFriendsEventImplCopyWith<_$LoadMutualFriendsEventImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RefreshFriendsEventImplCopyWith<$Res> {
  factory _$$RefreshFriendsEventImplCopyWith(_$RefreshFriendsEventImpl value,
          $Res Function(_$RefreshFriendsEventImpl) then) =
      __$$RefreshFriendsEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RefreshFriendsEventImplCopyWithImpl<$Res>
    extends _$FriendsEventCopyWithImpl<$Res, _$RefreshFriendsEventImpl>
    implements _$$RefreshFriendsEventImplCopyWith<$Res> {
  __$$RefreshFriendsEventImplCopyWithImpl(_$RefreshFriendsEventImpl _value,
      $Res Function(_$RefreshFriendsEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$RefreshFriendsEventImpl implements RefreshFriendsEvent {
  const _$RefreshFriendsEventImpl();

  @override
  String toString() {
    return 'FriendsEvent.refresh()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RefreshFriendsEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() loadSuggestions,
    required TResult Function(String userId) sendRequest,
    required TResult Function(String requestId) acceptRequest,
    required TResult Function(String requestId) declineRequest,
    required TResult Function(String requestId) cancelRequest,
    required TResult Function(String friendId) removeFriend,
    required TResult Function(String userId) loadMutualFriends,
    required TResult Function() refresh,
  }) {
    return refresh();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? loadSuggestions,
    TResult? Function(String userId)? sendRequest,
    TResult? Function(String requestId)? acceptRequest,
    TResult? Function(String requestId)? declineRequest,
    TResult? Function(String requestId)? cancelRequest,
    TResult? Function(String friendId)? removeFriend,
    TResult? Function(String userId)? loadMutualFriends,
    TResult? Function()? refresh,
  }) {
    return refresh?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? loadSuggestions,
    TResult Function(String userId)? sendRequest,
    TResult Function(String requestId)? acceptRequest,
    TResult Function(String requestId)? declineRequest,
    TResult Function(String requestId)? cancelRequest,
    TResult Function(String friendId)? removeFriend,
    TResult Function(String userId)? loadMutualFriends,
    TResult Function()? refresh,
    required TResult orElse(),
  }) {
    if (refresh != null) {
      return refresh();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadFriendsEvent value) load,
    required TResult Function(LoadSuggestionsEvent value) loadSuggestions,
    required TResult Function(SendRequestEvent value) sendRequest,
    required TResult Function(AcceptRequestEvent value) acceptRequest,
    required TResult Function(DeclineRequestEvent value) declineRequest,
    required TResult Function(CancelRequestEvent value) cancelRequest,
    required TResult Function(RemoveFriendEvent value) removeFriend,
    required TResult Function(LoadMutualFriendsEvent value) loadMutualFriends,
    required TResult Function(RefreshFriendsEvent value) refresh,
  }) {
    return refresh(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadFriendsEvent value)? load,
    TResult? Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult? Function(SendRequestEvent value)? sendRequest,
    TResult? Function(AcceptRequestEvent value)? acceptRequest,
    TResult? Function(DeclineRequestEvent value)? declineRequest,
    TResult? Function(CancelRequestEvent value)? cancelRequest,
    TResult? Function(RemoveFriendEvent value)? removeFriend,
    TResult? Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult? Function(RefreshFriendsEvent value)? refresh,
  }) {
    return refresh?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadFriendsEvent value)? load,
    TResult Function(LoadSuggestionsEvent value)? loadSuggestions,
    TResult Function(SendRequestEvent value)? sendRequest,
    TResult Function(AcceptRequestEvent value)? acceptRequest,
    TResult Function(DeclineRequestEvent value)? declineRequest,
    TResult Function(CancelRequestEvent value)? cancelRequest,
    TResult Function(RemoveFriendEvent value)? removeFriend,
    TResult Function(LoadMutualFriendsEvent value)? loadMutualFriends,
    TResult Function(RefreshFriendsEvent value)? refresh,
    required TResult orElse(),
  }) {
    if (refresh != null) {
      return refresh(this);
    }
    return orElse();
  }
}

abstract class RefreshFriendsEvent implements FriendsEvent {
  const factory RefreshFriendsEvent() = _$RefreshFriendsEventImpl;
}
