// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'friends_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FriendsState {

 List<Map<String, dynamic>> get friends; List<Map<String, dynamic>> get pendingRequests; List<Map<String, dynamic>> get sentRequests; List<Map<String, dynamic>> get suggestions; List<Map<String, dynamic>> get mutualFriends; bool get isLoading; bool get isLoadingSuggestions; String? get error; DateTime? get lastUpdated; Map<String, String> get relationshipCache;
/// Create a copy of FriendsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FriendsStateCopyWith<FriendsState> get copyWith => _$FriendsStateCopyWithImpl<FriendsState>(this as FriendsState, _$identity);

  /// Serializes this FriendsState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendsState&&const DeepCollectionEquality().equals(other.friends, friends)&&const DeepCollectionEquality().equals(other.pendingRequests, pendingRequests)&&const DeepCollectionEquality().equals(other.sentRequests, sentRequests)&&const DeepCollectionEquality().equals(other.suggestions, suggestions)&&const DeepCollectionEquality().equals(other.mutualFriends, mutualFriends)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingSuggestions, isLoadingSuggestions) || other.isLoadingSuggestions == isLoadingSuggestions)&&(identical(other.error, error) || other.error == error)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated)&&const DeepCollectionEquality().equals(other.relationshipCache, relationshipCache));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(friends),const DeepCollectionEquality().hash(pendingRequests),const DeepCollectionEquality().hash(sentRequests),const DeepCollectionEquality().hash(suggestions),const DeepCollectionEquality().hash(mutualFriends),isLoading,isLoadingSuggestions,error,lastUpdated,const DeepCollectionEquality().hash(relationshipCache));

@override
String toString() {
  return 'FriendsState(friends: $friends, pendingRequests: $pendingRequests, sentRequests: $sentRequests, suggestions: $suggestions, mutualFriends: $mutualFriends, isLoading: $isLoading, isLoadingSuggestions: $isLoadingSuggestions, error: $error, lastUpdated: $lastUpdated, relationshipCache: $relationshipCache)';
}


}

/// @nodoc
abstract mixin class $FriendsStateCopyWith<$Res>  {
  factory $FriendsStateCopyWith(FriendsState value, $Res Function(FriendsState) _then) = _$FriendsStateCopyWithImpl;
@useResult
$Res call({
 List<Map<String, dynamic>> friends, List<Map<String, dynamic>> pendingRequests, List<Map<String, dynamic>> sentRequests, List<Map<String, dynamic>> suggestions, List<Map<String, dynamic>> mutualFriends, bool isLoading, bool isLoadingSuggestions, String? error, DateTime? lastUpdated, Map<String, String> relationshipCache
});




}
/// @nodoc
class _$FriendsStateCopyWithImpl<$Res>
    implements $FriendsStateCopyWith<$Res> {
  _$FriendsStateCopyWithImpl(this._self, this._then);

  final FriendsState _self;
  final $Res Function(FriendsState) _then;

/// Create a copy of FriendsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? friends = null,Object? pendingRequests = null,Object? sentRequests = null,Object? suggestions = null,Object? mutualFriends = null,Object? isLoading = null,Object? isLoadingSuggestions = null,Object? error = freezed,Object? lastUpdated = freezed,Object? relationshipCache = null,}) {
  return _then(_self.copyWith(
friends: null == friends ? _self.friends : friends // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,pendingRequests: null == pendingRequests ? _self.pendingRequests : pendingRequests // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,sentRequests: null == sentRequests ? _self.sentRequests : sentRequests // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,suggestions: null == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,mutualFriends: null == mutualFriends ? _self.mutualFriends : mutualFriends // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingSuggestions: null == isLoadingSuggestions ? _self.isLoadingSuggestions : isLoadingSuggestions // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,relationshipCache: null == relationshipCache ? _self.relationshipCache : relationshipCache // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [FriendsState].
extension FriendsStatePatterns on FriendsState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FriendsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FriendsState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FriendsState value)  $default,){
final _that = this;
switch (_that) {
case _FriendsState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FriendsState value)?  $default,){
final _that = this;
switch (_that) {
case _FriendsState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Map<String, dynamic>> friends,  List<Map<String, dynamic>> pendingRequests,  List<Map<String, dynamic>> sentRequests,  List<Map<String, dynamic>> suggestions,  List<Map<String, dynamic>> mutualFriends,  bool isLoading,  bool isLoadingSuggestions,  String? error,  DateTime? lastUpdated,  Map<String, String> relationshipCache)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FriendsState() when $default != null:
return $default(_that.friends,_that.pendingRequests,_that.sentRequests,_that.suggestions,_that.mutualFriends,_that.isLoading,_that.isLoadingSuggestions,_that.error,_that.lastUpdated,_that.relationshipCache);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Map<String, dynamic>> friends,  List<Map<String, dynamic>> pendingRequests,  List<Map<String, dynamic>> sentRequests,  List<Map<String, dynamic>> suggestions,  List<Map<String, dynamic>> mutualFriends,  bool isLoading,  bool isLoadingSuggestions,  String? error,  DateTime? lastUpdated,  Map<String, String> relationshipCache)  $default,) {final _that = this;
switch (_that) {
case _FriendsState():
return $default(_that.friends,_that.pendingRequests,_that.sentRequests,_that.suggestions,_that.mutualFriends,_that.isLoading,_that.isLoadingSuggestions,_that.error,_that.lastUpdated,_that.relationshipCache);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Map<String, dynamic>> friends,  List<Map<String, dynamic>> pendingRequests,  List<Map<String, dynamic>> sentRequests,  List<Map<String, dynamic>> suggestions,  List<Map<String, dynamic>> mutualFriends,  bool isLoading,  bool isLoadingSuggestions,  String? error,  DateTime? lastUpdated,  Map<String, String> relationshipCache)?  $default,) {final _that = this;
switch (_that) {
case _FriendsState() when $default != null:
return $default(_that.friends,_that.pendingRequests,_that.sentRequests,_that.suggestions,_that.mutualFriends,_that.isLoading,_that.isLoadingSuggestions,_that.error,_that.lastUpdated,_that.relationshipCache);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FriendsState implements FriendsState {
  const _FriendsState({final  List<Map<String, dynamic>> friends = const [], final  List<Map<String, dynamic>> pendingRequests = const [], final  List<Map<String, dynamic>> sentRequests = const [], final  List<Map<String, dynamic>> suggestions = const [], final  List<Map<String, dynamic>> mutualFriends = const [], this.isLoading = false, this.isLoadingSuggestions = false, this.error = null, this.lastUpdated = null, final  Map<String, String> relationshipCache = const {}}): _friends = friends,_pendingRequests = pendingRequests,_sentRequests = sentRequests,_suggestions = suggestions,_mutualFriends = mutualFriends,_relationshipCache = relationshipCache;
  factory _FriendsState.fromJson(Map<String, dynamic> json) => _$FriendsStateFromJson(json);

 final  List<Map<String, dynamic>> _friends;
@override@JsonKey() List<Map<String, dynamic>> get friends {
  if (_friends is EqualUnmodifiableListView) return _friends;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_friends);
}

 final  List<Map<String, dynamic>> _pendingRequests;
@override@JsonKey() List<Map<String, dynamic>> get pendingRequests {
  if (_pendingRequests is EqualUnmodifiableListView) return _pendingRequests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pendingRequests);
}

 final  List<Map<String, dynamic>> _sentRequests;
@override@JsonKey() List<Map<String, dynamic>> get sentRequests {
  if (_sentRequests is EqualUnmodifiableListView) return _sentRequests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sentRequests);
}

 final  List<Map<String, dynamic>> _suggestions;
@override@JsonKey() List<Map<String, dynamic>> get suggestions {
  if (_suggestions is EqualUnmodifiableListView) return _suggestions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suggestions);
}

 final  List<Map<String, dynamic>> _mutualFriends;
@override@JsonKey() List<Map<String, dynamic>> get mutualFriends {
  if (_mutualFriends is EqualUnmodifiableListView) return _mutualFriends;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mutualFriends);
}

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingSuggestions;
@override@JsonKey() final  String? error;
@override@JsonKey() final  DateTime? lastUpdated;
 final  Map<String, String> _relationshipCache;
@override@JsonKey() Map<String, String> get relationshipCache {
  if (_relationshipCache is EqualUnmodifiableMapView) return _relationshipCache;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_relationshipCache);
}


/// Create a copy of FriendsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FriendsStateCopyWith<_FriendsState> get copyWith => __$FriendsStateCopyWithImpl<_FriendsState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FriendsStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FriendsState&&const DeepCollectionEquality().equals(other._friends, _friends)&&const DeepCollectionEquality().equals(other._pendingRequests, _pendingRequests)&&const DeepCollectionEquality().equals(other._sentRequests, _sentRequests)&&const DeepCollectionEquality().equals(other._suggestions, _suggestions)&&const DeepCollectionEquality().equals(other._mutualFriends, _mutualFriends)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingSuggestions, isLoadingSuggestions) || other.isLoadingSuggestions == isLoadingSuggestions)&&(identical(other.error, error) || other.error == error)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated)&&const DeepCollectionEquality().equals(other._relationshipCache, _relationshipCache));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_friends),const DeepCollectionEquality().hash(_pendingRequests),const DeepCollectionEquality().hash(_sentRequests),const DeepCollectionEquality().hash(_suggestions),const DeepCollectionEquality().hash(_mutualFriends),isLoading,isLoadingSuggestions,error,lastUpdated,const DeepCollectionEquality().hash(_relationshipCache));

@override
String toString() {
  return 'FriendsState(friends: $friends, pendingRequests: $pendingRequests, sentRequests: $sentRequests, suggestions: $suggestions, mutualFriends: $mutualFriends, isLoading: $isLoading, isLoadingSuggestions: $isLoadingSuggestions, error: $error, lastUpdated: $lastUpdated, relationshipCache: $relationshipCache)';
}


}

/// @nodoc
abstract mixin class _$FriendsStateCopyWith<$Res> implements $FriendsStateCopyWith<$Res> {
  factory _$FriendsStateCopyWith(_FriendsState value, $Res Function(_FriendsState) _then) = __$FriendsStateCopyWithImpl;
@override @useResult
$Res call({
 List<Map<String, dynamic>> friends, List<Map<String, dynamic>> pendingRequests, List<Map<String, dynamic>> sentRequests, List<Map<String, dynamic>> suggestions, List<Map<String, dynamic>> mutualFriends, bool isLoading, bool isLoadingSuggestions, String? error, DateTime? lastUpdated, Map<String, String> relationshipCache
});




}
/// @nodoc
class __$FriendsStateCopyWithImpl<$Res>
    implements _$FriendsStateCopyWith<$Res> {
  __$FriendsStateCopyWithImpl(this._self, this._then);

  final _FriendsState _self;
  final $Res Function(_FriendsState) _then;

/// Create a copy of FriendsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? friends = null,Object? pendingRequests = null,Object? sentRequests = null,Object? suggestions = null,Object? mutualFriends = null,Object? isLoading = null,Object? isLoadingSuggestions = null,Object? error = freezed,Object? lastUpdated = freezed,Object? relationshipCache = null,}) {
  return _then(_FriendsState(
friends: null == friends ? _self._friends : friends // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,pendingRequests: null == pendingRequests ? _self._pendingRequests : pendingRequests // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,sentRequests: null == sentRequests ? _self._sentRequests : sentRequests // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,suggestions: null == suggestions ? _self._suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,mutualFriends: null == mutualFriends ? _self._mutualFriends : mutualFriends // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingSuggestions: null == isLoadingSuggestions ? _self.isLoadingSuggestions : isLoadingSuggestions // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,relationshipCache: null == relationshipCache ? _self._relationshipCache : relationshipCache // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc
mixin _$FriendsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FriendsEvent()';
}


}

/// @nodoc
class $FriendsEventCopyWith<$Res>  {
$FriendsEventCopyWith(FriendsEvent _, $Res Function(FriendsEvent) __);
}


/// Adds pattern-matching-related methods to [FriendsEvent].
extension FriendsEventPatterns on FriendsEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadFriendsEvent value)?  load,TResult Function( LoadSuggestionsEvent value)?  loadSuggestions,TResult Function( SendRequestEvent value)?  sendRequest,TResult Function( AcceptRequestEvent value)?  acceptRequest,TResult Function( DeclineRequestEvent value)?  declineRequest,TResult Function( CancelRequestEvent value)?  cancelRequest,TResult Function( RemoveFriendEvent value)?  removeFriend,TResult Function( LoadMutualFriendsEvent value)?  loadMutualFriends,TResult Function( RefreshFriendsEvent value)?  refresh,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadFriendsEvent() when load != null:
return load(_that);case LoadSuggestionsEvent() when loadSuggestions != null:
return loadSuggestions(_that);case SendRequestEvent() when sendRequest != null:
return sendRequest(_that);case AcceptRequestEvent() when acceptRequest != null:
return acceptRequest(_that);case DeclineRequestEvent() when declineRequest != null:
return declineRequest(_that);case CancelRequestEvent() when cancelRequest != null:
return cancelRequest(_that);case RemoveFriendEvent() when removeFriend != null:
return removeFriend(_that);case LoadMutualFriendsEvent() when loadMutualFriends != null:
return loadMutualFriends(_that);case RefreshFriendsEvent() when refresh != null:
return refresh(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadFriendsEvent value)  load,required TResult Function( LoadSuggestionsEvent value)  loadSuggestions,required TResult Function( SendRequestEvent value)  sendRequest,required TResult Function( AcceptRequestEvent value)  acceptRequest,required TResult Function( DeclineRequestEvent value)  declineRequest,required TResult Function( CancelRequestEvent value)  cancelRequest,required TResult Function( RemoveFriendEvent value)  removeFriend,required TResult Function( LoadMutualFriendsEvent value)  loadMutualFriends,required TResult Function( RefreshFriendsEvent value)  refresh,}){
final _that = this;
switch (_that) {
case LoadFriendsEvent():
return load(_that);case LoadSuggestionsEvent():
return loadSuggestions(_that);case SendRequestEvent():
return sendRequest(_that);case AcceptRequestEvent():
return acceptRequest(_that);case DeclineRequestEvent():
return declineRequest(_that);case CancelRequestEvent():
return cancelRequest(_that);case RemoveFriendEvent():
return removeFriend(_that);case LoadMutualFriendsEvent():
return loadMutualFriends(_that);case RefreshFriendsEvent():
return refresh(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadFriendsEvent value)?  load,TResult? Function( LoadSuggestionsEvent value)?  loadSuggestions,TResult? Function( SendRequestEvent value)?  sendRequest,TResult? Function( AcceptRequestEvent value)?  acceptRequest,TResult? Function( DeclineRequestEvent value)?  declineRequest,TResult? Function( CancelRequestEvent value)?  cancelRequest,TResult? Function( RemoveFriendEvent value)?  removeFriend,TResult? Function( LoadMutualFriendsEvent value)?  loadMutualFriends,TResult? Function( RefreshFriendsEvent value)?  refresh,}){
final _that = this;
switch (_that) {
case LoadFriendsEvent() when load != null:
return load(_that);case LoadSuggestionsEvent() when loadSuggestions != null:
return loadSuggestions(_that);case SendRequestEvent() when sendRequest != null:
return sendRequest(_that);case AcceptRequestEvent() when acceptRequest != null:
return acceptRequest(_that);case DeclineRequestEvent() when declineRequest != null:
return declineRequest(_that);case CancelRequestEvent() when cancelRequest != null:
return cancelRequest(_that);case RemoveFriendEvent() when removeFriend != null:
return removeFriend(_that);case LoadMutualFriendsEvent() when loadMutualFriends != null:
return loadMutualFriends(_that);case RefreshFriendsEvent() when refresh != null:
return refresh(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function()?  loadSuggestions,TResult Function( String userId)?  sendRequest,TResult Function( String requestId)?  acceptRequest,TResult Function( String requestId)?  declineRequest,TResult Function( String requestId)?  cancelRequest,TResult Function( String friendId)?  removeFriend,TResult Function( String userId)?  loadMutualFriends,TResult Function()?  refresh,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadFriendsEvent() when load != null:
return load();case LoadSuggestionsEvent() when loadSuggestions != null:
return loadSuggestions();case SendRequestEvent() when sendRequest != null:
return sendRequest(_that.userId);case AcceptRequestEvent() when acceptRequest != null:
return acceptRequest(_that.requestId);case DeclineRequestEvent() when declineRequest != null:
return declineRequest(_that.requestId);case CancelRequestEvent() when cancelRequest != null:
return cancelRequest(_that.requestId);case RemoveFriendEvent() when removeFriend != null:
return removeFriend(_that.friendId);case LoadMutualFriendsEvent() when loadMutualFriends != null:
return loadMutualFriends(_that.userId);case RefreshFriendsEvent() when refresh != null:
return refresh();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function()  loadSuggestions,required TResult Function( String userId)  sendRequest,required TResult Function( String requestId)  acceptRequest,required TResult Function( String requestId)  declineRequest,required TResult Function( String requestId)  cancelRequest,required TResult Function( String friendId)  removeFriend,required TResult Function( String userId)  loadMutualFriends,required TResult Function()  refresh,}) {final _that = this;
switch (_that) {
case LoadFriendsEvent():
return load();case LoadSuggestionsEvent():
return loadSuggestions();case SendRequestEvent():
return sendRequest(_that.userId);case AcceptRequestEvent():
return acceptRequest(_that.requestId);case DeclineRequestEvent():
return declineRequest(_that.requestId);case CancelRequestEvent():
return cancelRequest(_that.requestId);case RemoveFriendEvent():
return removeFriend(_that.friendId);case LoadMutualFriendsEvent():
return loadMutualFriends(_that.userId);case RefreshFriendsEvent():
return refresh();case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function()?  loadSuggestions,TResult? Function( String userId)?  sendRequest,TResult? Function( String requestId)?  acceptRequest,TResult? Function( String requestId)?  declineRequest,TResult? Function( String requestId)?  cancelRequest,TResult? Function( String friendId)?  removeFriend,TResult? Function( String userId)?  loadMutualFriends,TResult? Function()?  refresh,}) {final _that = this;
switch (_that) {
case LoadFriendsEvent() when load != null:
return load();case LoadSuggestionsEvent() when loadSuggestions != null:
return loadSuggestions();case SendRequestEvent() when sendRequest != null:
return sendRequest(_that.userId);case AcceptRequestEvent() when acceptRequest != null:
return acceptRequest(_that.requestId);case DeclineRequestEvent() when declineRequest != null:
return declineRequest(_that.requestId);case CancelRequestEvent() when cancelRequest != null:
return cancelRequest(_that.requestId);case RemoveFriendEvent() when removeFriend != null:
return removeFriend(_that.friendId);case LoadMutualFriendsEvent() when loadMutualFriends != null:
return loadMutualFriends(_that.userId);case RefreshFriendsEvent() when refresh != null:
return refresh();case _:
  return null;

}
}

}

/// @nodoc


class LoadFriendsEvent implements FriendsEvent {
  const LoadFriendsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadFriendsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FriendsEvent.load()';
}


}




/// @nodoc


class LoadSuggestionsEvent implements FriendsEvent {
  const LoadSuggestionsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadSuggestionsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FriendsEvent.loadSuggestions()';
}


}




/// @nodoc


class SendRequestEvent implements FriendsEvent {
  const SendRequestEvent({required this.userId});
  

 final  String userId;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SendRequestEventCopyWith<SendRequestEvent> get copyWith => _$SendRequestEventCopyWithImpl<SendRequestEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SendRequestEvent&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'FriendsEvent.sendRequest(userId: $userId)';
}


}

/// @nodoc
abstract mixin class $SendRequestEventCopyWith<$Res> implements $FriendsEventCopyWith<$Res> {
  factory $SendRequestEventCopyWith(SendRequestEvent value, $Res Function(SendRequestEvent) _then) = _$SendRequestEventCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class _$SendRequestEventCopyWithImpl<$Res>
    implements $SendRequestEventCopyWith<$Res> {
  _$SendRequestEventCopyWithImpl(this._self, this._then);

  final SendRequestEvent _self;
  final $Res Function(SendRequestEvent) _then;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(SendRequestEvent(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AcceptRequestEvent implements FriendsEvent {
  const AcceptRequestEvent({required this.requestId});
  

 final  String requestId;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AcceptRequestEventCopyWith<AcceptRequestEvent> get copyWith => _$AcceptRequestEventCopyWithImpl<AcceptRequestEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AcceptRequestEvent&&(identical(other.requestId, requestId) || other.requestId == requestId));
}


@override
int get hashCode => Object.hash(runtimeType,requestId);

@override
String toString() {
  return 'FriendsEvent.acceptRequest(requestId: $requestId)';
}


}

/// @nodoc
abstract mixin class $AcceptRequestEventCopyWith<$Res> implements $FriendsEventCopyWith<$Res> {
  factory $AcceptRequestEventCopyWith(AcceptRequestEvent value, $Res Function(AcceptRequestEvent) _then) = _$AcceptRequestEventCopyWithImpl;
@useResult
$Res call({
 String requestId
});




}
/// @nodoc
class _$AcceptRequestEventCopyWithImpl<$Res>
    implements $AcceptRequestEventCopyWith<$Res> {
  _$AcceptRequestEventCopyWithImpl(this._self, this._then);

  final AcceptRequestEvent _self;
  final $Res Function(AcceptRequestEvent) _then;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? requestId = null,}) {
  return _then(AcceptRequestEvent(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class DeclineRequestEvent implements FriendsEvent {
  const DeclineRequestEvent({required this.requestId});
  

 final  String requestId;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeclineRequestEventCopyWith<DeclineRequestEvent> get copyWith => _$DeclineRequestEventCopyWithImpl<DeclineRequestEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeclineRequestEvent&&(identical(other.requestId, requestId) || other.requestId == requestId));
}


@override
int get hashCode => Object.hash(runtimeType,requestId);

@override
String toString() {
  return 'FriendsEvent.declineRequest(requestId: $requestId)';
}


}

/// @nodoc
abstract mixin class $DeclineRequestEventCopyWith<$Res> implements $FriendsEventCopyWith<$Res> {
  factory $DeclineRequestEventCopyWith(DeclineRequestEvent value, $Res Function(DeclineRequestEvent) _then) = _$DeclineRequestEventCopyWithImpl;
@useResult
$Res call({
 String requestId
});




}
/// @nodoc
class _$DeclineRequestEventCopyWithImpl<$Res>
    implements $DeclineRequestEventCopyWith<$Res> {
  _$DeclineRequestEventCopyWithImpl(this._self, this._then);

  final DeclineRequestEvent _self;
  final $Res Function(DeclineRequestEvent) _then;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? requestId = null,}) {
  return _then(DeclineRequestEvent(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CancelRequestEvent implements FriendsEvent {
  const CancelRequestEvent({required this.requestId});
  

 final  String requestId;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancelRequestEventCopyWith<CancelRequestEvent> get copyWith => _$CancelRequestEventCopyWithImpl<CancelRequestEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelRequestEvent&&(identical(other.requestId, requestId) || other.requestId == requestId));
}


@override
int get hashCode => Object.hash(runtimeType,requestId);

@override
String toString() {
  return 'FriendsEvent.cancelRequest(requestId: $requestId)';
}


}

/// @nodoc
abstract mixin class $CancelRequestEventCopyWith<$Res> implements $FriendsEventCopyWith<$Res> {
  factory $CancelRequestEventCopyWith(CancelRequestEvent value, $Res Function(CancelRequestEvent) _then) = _$CancelRequestEventCopyWithImpl;
@useResult
$Res call({
 String requestId
});




}
/// @nodoc
class _$CancelRequestEventCopyWithImpl<$Res>
    implements $CancelRequestEventCopyWith<$Res> {
  _$CancelRequestEventCopyWithImpl(this._self, this._then);

  final CancelRequestEvent _self;
  final $Res Function(CancelRequestEvent) _then;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? requestId = null,}) {
  return _then(CancelRequestEvent(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RemoveFriendEvent implements FriendsEvent {
  const RemoveFriendEvent({required this.friendId});
  

 final  String friendId;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveFriendEventCopyWith<RemoveFriendEvent> get copyWith => _$RemoveFriendEventCopyWithImpl<RemoveFriendEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveFriendEvent&&(identical(other.friendId, friendId) || other.friendId == friendId));
}


@override
int get hashCode => Object.hash(runtimeType,friendId);

@override
String toString() {
  return 'FriendsEvent.removeFriend(friendId: $friendId)';
}


}

/// @nodoc
abstract mixin class $RemoveFriendEventCopyWith<$Res> implements $FriendsEventCopyWith<$Res> {
  factory $RemoveFriendEventCopyWith(RemoveFriendEvent value, $Res Function(RemoveFriendEvent) _then) = _$RemoveFriendEventCopyWithImpl;
@useResult
$Res call({
 String friendId
});




}
/// @nodoc
class _$RemoveFriendEventCopyWithImpl<$Res>
    implements $RemoveFriendEventCopyWith<$Res> {
  _$RemoveFriendEventCopyWithImpl(this._self, this._then);

  final RemoveFriendEvent _self;
  final $Res Function(RemoveFriendEvent) _then;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? friendId = null,}) {
  return _then(RemoveFriendEvent(
friendId: null == friendId ? _self.friendId : friendId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LoadMutualFriendsEvent implements FriendsEvent {
  const LoadMutualFriendsEvent({required this.userId});
  

 final  String userId;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadMutualFriendsEventCopyWith<LoadMutualFriendsEvent> get copyWith => _$LoadMutualFriendsEventCopyWithImpl<LoadMutualFriendsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadMutualFriendsEvent&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'FriendsEvent.loadMutualFriends(userId: $userId)';
}


}

/// @nodoc
abstract mixin class $LoadMutualFriendsEventCopyWith<$Res> implements $FriendsEventCopyWith<$Res> {
  factory $LoadMutualFriendsEventCopyWith(LoadMutualFriendsEvent value, $Res Function(LoadMutualFriendsEvent) _then) = _$LoadMutualFriendsEventCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class _$LoadMutualFriendsEventCopyWithImpl<$Res>
    implements $LoadMutualFriendsEventCopyWith<$Res> {
  _$LoadMutualFriendsEventCopyWithImpl(this._self, this._then);

  final LoadMutualFriendsEvent _self;
  final $Res Function(LoadMutualFriendsEvent) _then;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(LoadMutualFriendsEvent(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RefreshFriendsEvent implements FriendsEvent {
  const RefreshFriendsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshFriendsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FriendsEvent.refresh()';
}


}




// dart format on
