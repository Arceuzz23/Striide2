// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthState {

@JsonKey(includeFromJson: false, includeToJson: false) User? get user; bool get isLoading; bool get isAuthenticated; String? get error;@JsonKey(includeFromJson: false, includeToJson: false) Session? get session;
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStateCopyWith<AuthState> get copyWith => _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);

  /// Serializes this AuthState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState&&(identical(other.user, user) || other.user == user)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isAuthenticated, isAuthenticated) || other.isAuthenticated == isAuthenticated)&&(identical(other.error, error) || other.error == error)&&(identical(other.session, session) || other.session == session));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,isLoading,isAuthenticated,error,session);

@override
String toString() {
  return 'AuthState(user: $user, isLoading: $isLoading, isAuthenticated: $isAuthenticated, error: $error, session: $session)';
}


}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res>  {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) = _$AuthStateCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) User? user, bool isLoading, bool isAuthenticated, String? error,@JsonKey(includeFromJson: false, includeToJson: false) Session? session
});




}
/// @nodoc
class _$AuthStateCopyWithImpl<$Res>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = freezed,Object? isLoading = null,Object? isAuthenticated = null,Object? error = freezed,Object? session = freezed,}) {
  return _then(_self.copyWith(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isAuthenticated: null == isAuthenticated ? _self.isAuthenticated : isAuthenticated // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as Session?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthState value)  $default,){
final _that = this;
switch (_that) {
case _AuthState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  User? user,  bool isLoading,  bool isAuthenticated,  String? error, @JsonKey(includeFromJson: false, includeToJson: false)  Session? session)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.user,_that.isLoading,_that.isAuthenticated,_that.error,_that.session);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  User? user,  bool isLoading,  bool isAuthenticated,  String? error, @JsonKey(includeFromJson: false, includeToJson: false)  Session? session)  $default,) {final _that = this;
switch (_that) {
case _AuthState():
return $default(_that.user,_that.isLoading,_that.isAuthenticated,_that.error,_that.session);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeFromJson: false, includeToJson: false)  User? user,  bool isLoading,  bool isAuthenticated,  String? error, @JsonKey(includeFromJson: false, includeToJson: false)  Session? session)?  $default,) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.user,_that.isLoading,_that.isAuthenticated,_that.error,_that.session);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthState implements AuthState {
  const _AuthState({@JsonKey(includeFromJson: false, includeToJson: false) this.user = null, this.isLoading = false, this.isAuthenticated = false, this.error = null, @JsonKey(includeFromJson: false, includeToJson: false) this.session = null});
  factory _AuthState.fromJson(Map<String, dynamic> json) => _$AuthStateFromJson(json);

@override@JsonKey(includeFromJson: false, includeToJson: false) final  User? user;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isAuthenticated;
@override@JsonKey() final  String? error;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  Session? session;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthStateCopyWith<_AuthState> get copyWith => __$AuthStateCopyWithImpl<_AuthState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthState&&(identical(other.user, user) || other.user == user)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isAuthenticated, isAuthenticated) || other.isAuthenticated == isAuthenticated)&&(identical(other.error, error) || other.error == error)&&(identical(other.session, session) || other.session == session));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,isLoading,isAuthenticated,error,session);

@override
String toString() {
  return 'AuthState(user: $user, isLoading: $isLoading, isAuthenticated: $isAuthenticated, error: $error, session: $session)';
}


}

/// @nodoc
abstract mixin class _$AuthStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthStateCopyWith(_AuthState value, $Res Function(_AuthState) _then) = __$AuthStateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) User? user, bool isLoading, bool isAuthenticated, String? error,@JsonKey(includeFromJson: false, includeToJson: false) Session? session
});




}
/// @nodoc
class __$AuthStateCopyWithImpl<$Res>
    implements _$AuthStateCopyWith<$Res> {
  __$AuthStateCopyWithImpl(this._self, this._then);

  final _AuthState _self;
  final $Res Function(_AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = freezed,Object? isLoading = null,Object? isAuthenticated = null,Object? error = freezed,Object? session = freezed,}) {
  return _then(_AuthState(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isAuthenticated: null == isAuthenticated ? _self.isAuthenticated : isAuthenticated // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as Session?,
  ));
}


}

/// @nodoc
mixin _$AuthEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent()';
}


}

/// @nodoc
class $AuthEventCopyWith<$Res>  {
$AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}


/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SignInEvent value)?  signIn,TResult Function( SignOutEvent value)?  signOut,TResult Function( VerifyOTPEvent value)?  verifyOTP,TResult Function( UpdateProfileEvent value)?  updateProfile,TResult Function( SessionChangedEvent value)?  sessionChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SignInEvent() when signIn != null:
return signIn(_that);case SignOutEvent() when signOut != null:
return signOut(_that);case VerifyOTPEvent() when verifyOTP != null:
return verifyOTP(_that);case UpdateProfileEvent() when updateProfile != null:
return updateProfile(_that);case SessionChangedEvent() when sessionChanged != null:
return sessionChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SignInEvent value)  signIn,required TResult Function( SignOutEvent value)  signOut,required TResult Function( VerifyOTPEvent value)  verifyOTP,required TResult Function( UpdateProfileEvent value)  updateProfile,required TResult Function( SessionChangedEvent value)  sessionChanged,}){
final _that = this;
switch (_that) {
case SignInEvent():
return signIn(_that);case SignOutEvent():
return signOut(_that);case VerifyOTPEvent():
return verifyOTP(_that);case UpdateProfileEvent():
return updateProfile(_that);case SessionChangedEvent():
return sessionChanged(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SignInEvent value)?  signIn,TResult? Function( SignOutEvent value)?  signOut,TResult? Function( VerifyOTPEvent value)?  verifyOTP,TResult? Function( UpdateProfileEvent value)?  updateProfile,TResult? Function( SessionChangedEvent value)?  sessionChanged,}){
final _that = this;
switch (_that) {
case SignInEvent() when signIn != null:
return signIn(_that);case SignOutEvent() when signOut != null:
return signOut(_that);case VerifyOTPEvent() when verifyOTP != null:
return verifyOTP(_that);case UpdateProfileEvent() when updateProfile != null:
return updateProfile(_that);case SessionChangedEvent() when sessionChanged != null:
return sessionChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String email,  String? password)?  signIn,TResult Function()?  signOut,TResult Function( String email,  String token)?  verifyOTP,TResult Function( String userId,  Map<String, dynamic>? attributes)?  updateProfile,TResult Function( Session? session)?  sessionChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SignInEvent() when signIn != null:
return signIn(_that.email,_that.password);case SignOutEvent() when signOut != null:
return signOut();case VerifyOTPEvent() when verifyOTP != null:
return verifyOTP(_that.email,_that.token);case UpdateProfileEvent() when updateProfile != null:
return updateProfile(_that.userId,_that.attributes);case SessionChangedEvent() when sessionChanged != null:
return sessionChanged(_that.session);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String email,  String? password)  signIn,required TResult Function()  signOut,required TResult Function( String email,  String token)  verifyOTP,required TResult Function( String userId,  Map<String, dynamic>? attributes)  updateProfile,required TResult Function( Session? session)  sessionChanged,}) {final _that = this;
switch (_that) {
case SignInEvent():
return signIn(_that.email,_that.password);case SignOutEvent():
return signOut();case VerifyOTPEvent():
return verifyOTP(_that.email,_that.token);case UpdateProfileEvent():
return updateProfile(_that.userId,_that.attributes);case SessionChangedEvent():
return sessionChanged(_that.session);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String email,  String? password)?  signIn,TResult? Function()?  signOut,TResult? Function( String email,  String token)?  verifyOTP,TResult? Function( String userId,  Map<String, dynamic>? attributes)?  updateProfile,TResult? Function( Session? session)?  sessionChanged,}) {final _that = this;
switch (_that) {
case SignInEvent() when signIn != null:
return signIn(_that.email,_that.password);case SignOutEvent() when signOut != null:
return signOut();case VerifyOTPEvent() when verifyOTP != null:
return verifyOTP(_that.email,_that.token);case UpdateProfileEvent() when updateProfile != null:
return updateProfile(_that.userId,_that.attributes);case SessionChangedEvent() when sessionChanged != null:
return sessionChanged(_that.session);case _:
  return null;

}
}

}

/// @nodoc


class SignInEvent implements AuthEvent {
  const SignInEvent({required this.email, this.password});
  

 final  String email;
 final  String? password;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignInEventCopyWith<SignInEvent> get copyWith => _$SignInEventCopyWithImpl<SignInEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignInEvent&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,email,password);

@override
String toString() {
  return 'AuthEvent.signIn(email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class $SignInEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $SignInEventCopyWith(SignInEvent value, $Res Function(SignInEvent) _then) = _$SignInEventCopyWithImpl;
@useResult
$Res call({
 String email, String? password
});




}
/// @nodoc
class _$SignInEventCopyWithImpl<$Res>
    implements $SignInEventCopyWith<$Res> {
  _$SignInEventCopyWithImpl(this._self, this._then);

  final SignInEvent _self;
  final $Res Function(SignInEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = freezed,}) {
  return _then(SignInEvent(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class SignOutEvent implements AuthEvent {
  const SignOutEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignOutEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.signOut()';
}


}




/// @nodoc


class VerifyOTPEvent implements AuthEvent {
  const VerifyOTPEvent({required this.email, required this.token});
  

 final  String email;
 final  String token;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerifyOTPEventCopyWith<VerifyOTPEvent> get copyWith => _$VerifyOTPEventCopyWithImpl<VerifyOTPEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerifyOTPEvent&&(identical(other.email, email) || other.email == email)&&(identical(other.token, token) || other.token == token));
}


@override
int get hashCode => Object.hash(runtimeType,email,token);

@override
String toString() {
  return 'AuthEvent.verifyOTP(email: $email, token: $token)';
}


}

/// @nodoc
abstract mixin class $VerifyOTPEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $VerifyOTPEventCopyWith(VerifyOTPEvent value, $Res Function(VerifyOTPEvent) _then) = _$VerifyOTPEventCopyWithImpl;
@useResult
$Res call({
 String email, String token
});




}
/// @nodoc
class _$VerifyOTPEventCopyWithImpl<$Res>
    implements $VerifyOTPEventCopyWith<$Res> {
  _$VerifyOTPEventCopyWithImpl(this._self, this._then);

  final VerifyOTPEvent _self;
  final $Res Function(VerifyOTPEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? token = null,}) {
  return _then(VerifyOTPEvent(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateProfileEvent implements AuthEvent {
  const UpdateProfileEvent({required this.userId, final  Map<String, dynamic>? attributes}): _attributes = attributes;
  

 final  String userId;
 final  Map<String, dynamic>? _attributes;
 Map<String, dynamic>? get attributes {
  final value = _attributes;
  if (value == null) return null;
  if (_attributes is EqualUnmodifiableMapView) return _attributes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProfileEventCopyWith<UpdateProfileEvent> get copyWith => _$UpdateProfileEventCopyWithImpl<UpdateProfileEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProfileEvent&&(identical(other.userId, userId) || other.userId == userId)&&const DeepCollectionEquality().equals(other._attributes, _attributes));
}


@override
int get hashCode => Object.hash(runtimeType,userId,const DeepCollectionEquality().hash(_attributes));

@override
String toString() {
  return 'AuthEvent.updateProfile(userId: $userId, attributes: $attributes)';
}


}

/// @nodoc
abstract mixin class $UpdateProfileEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $UpdateProfileEventCopyWith(UpdateProfileEvent value, $Res Function(UpdateProfileEvent) _then) = _$UpdateProfileEventCopyWithImpl;
@useResult
$Res call({
 String userId, Map<String, dynamic>? attributes
});




}
/// @nodoc
class _$UpdateProfileEventCopyWithImpl<$Res>
    implements $UpdateProfileEventCopyWith<$Res> {
  _$UpdateProfileEventCopyWithImpl(this._self, this._then);

  final UpdateProfileEvent _self;
  final $Res Function(UpdateProfileEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? attributes = freezed,}) {
  return _then(UpdateProfileEvent(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,attributes: freezed == attributes ? _self._attributes : attributes // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

/// @nodoc


class SessionChangedEvent implements AuthEvent {
  const SessionChangedEvent({this.session});
  

 final  Session? session;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionChangedEventCopyWith<SessionChangedEvent> get copyWith => _$SessionChangedEventCopyWithImpl<SessionChangedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionChangedEvent&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode => Object.hash(runtimeType,session);

@override
String toString() {
  return 'AuthEvent.sessionChanged(session: $session)';
}


}

/// @nodoc
abstract mixin class $SessionChangedEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $SessionChangedEventCopyWith(SessionChangedEvent value, $Res Function(SessionChangedEvent) _then) = _$SessionChangedEventCopyWithImpl;
@useResult
$Res call({
 Session? session
});




}
/// @nodoc
class _$SessionChangedEventCopyWithImpl<$Res>
    implements $SessionChangedEventCopyWith<$Res> {
  _$SessionChangedEventCopyWithImpl(this._self, this._then);

  final SessionChangedEvent _self;
  final $Res Function(SessionChangedEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? session = freezed,}) {
  return _then(SessionChangedEvent(
session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as Session?,
  ));
}


}

// dart format on
