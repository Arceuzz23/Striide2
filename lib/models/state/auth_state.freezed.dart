// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AuthState _$AuthStateFromJson(Map<String, dynamic> json) {
  return _AuthState.fromJson(json);
}

/// @nodoc
mixin _$AuthState {
  @JsonKey(includeFromJson: false, includeToJson: false)
  User? get user => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isAuthenticated => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  Session? get session => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AuthStateCopyWith<AuthState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) then) =
      _$AuthStateCopyWithImpl<$Res, AuthState>;
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false) User? user,
      bool isLoading,
      bool isAuthenticated,
      String? error,
      @JsonKey(includeFromJson: false, includeToJson: false) Session? session});
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res, $Val extends AuthState>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = freezed,
    Object? isLoading = null,
    Object? isAuthenticated = null,
    Object? error = freezed,
    Object? session = freezed,
  }) {
    return _then(_value.copyWith(
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isAuthenticated: null == isAuthenticated
          ? _value.isAuthenticated
          : isAuthenticated // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      session: freezed == session
          ? _value.session
          : session // ignore: cast_nullable_to_non_nullable
              as Session?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuthStateImplCopyWith<$Res>
    implements $AuthStateCopyWith<$Res> {
  factory _$$AuthStateImplCopyWith(
          _$AuthStateImpl value, $Res Function(_$AuthStateImpl) then) =
      __$$AuthStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false) User? user,
      bool isLoading,
      bool isAuthenticated,
      String? error,
      @JsonKey(includeFromJson: false, includeToJson: false) Session? session});
}

/// @nodoc
class __$$AuthStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthStateImpl>
    implements _$$AuthStateImplCopyWith<$Res> {
  __$$AuthStateImplCopyWithImpl(
      _$AuthStateImpl _value, $Res Function(_$AuthStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = freezed,
    Object? isLoading = null,
    Object? isAuthenticated = null,
    Object? error = freezed,
    Object? session = freezed,
  }) {
    return _then(_$AuthStateImpl(
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isAuthenticated: null == isAuthenticated
          ? _value.isAuthenticated
          : isAuthenticated // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      session: freezed == session
          ? _value.session
          : session // ignore: cast_nullable_to_non_nullable
              as Session?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthStateImpl implements _AuthState {
  const _$AuthStateImpl(
      {@JsonKey(includeFromJson: false, includeToJson: false) this.user = null,
      this.isLoading = false,
      this.isAuthenticated = false,
      this.error = null,
      @JsonKey(includeFromJson: false, includeToJson: false)
      this.session = null});

  factory _$AuthStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthStateImplFromJson(json);

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final User? user;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isAuthenticated;
  @override
  @JsonKey()
  final String? error;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final Session? session;

  @override
  String toString() {
    return 'AuthState(user: $user, isLoading: $isLoading, isAuthenticated: $isAuthenticated, error: $error, session: $session)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthStateImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isAuthenticated, isAuthenticated) ||
                other.isAuthenticated == isAuthenticated) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.session, session) || other.session == session));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, user, isLoading, isAuthenticated, error, session);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthStateImplCopyWith<_$AuthStateImpl> get copyWith =>
      __$$AuthStateImplCopyWithImpl<_$AuthStateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthStateImplToJson(
      this,
    );
  }
}

abstract class _AuthState implements AuthState {
  const factory _AuthState(
      {@JsonKey(includeFromJson: false, includeToJson: false) final User? user,
      final bool isLoading,
      final bool isAuthenticated,
      final String? error,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final Session? session}) = _$AuthStateImpl;

  factory _AuthState.fromJson(Map<String, dynamic> json) =
      _$AuthStateImpl.fromJson;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  User? get user;
  @override
  bool get isLoading;
  @override
  bool get isAuthenticated;
  @override
  String? get error;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  Session? get session;
  @override
  @JsonKey(ignore: true)
  _$$AuthStateImplCopyWith<_$AuthStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AuthEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email, String? password) signIn,
    required TResult Function() signOut,
    required TResult Function(String email, String token) verifyOTP,
    required TResult Function(String userId, Map<String, dynamic>? attributes)
        updateProfile,
    required TResult Function(Session? session) sessionChanged,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String? password)? signIn,
    TResult? Function()? signOut,
    TResult? Function(String email, String token)? verifyOTP,
    TResult? Function(String userId, Map<String, dynamic>? attributes)?
        updateProfile,
    TResult? Function(Session? session)? sessionChanged,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String? password)? signIn,
    TResult Function()? signOut,
    TResult Function(String email, String token)? verifyOTP,
    TResult Function(String userId, Map<String, dynamic>? attributes)?
        updateProfile,
    TResult Function(Session? session)? sessionChanged,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SignInEvent value) signIn,
    required TResult Function(SignOutEvent value) signOut,
    required TResult Function(VerifyOTPEvent value) verifyOTP,
    required TResult Function(UpdateProfileEvent value) updateProfile,
    required TResult Function(SessionChangedEvent value) sessionChanged,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SignInEvent value)? signIn,
    TResult? Function(SignOutEvent value)? signOut,
    TResult? Function(VerifyOTPEvent value)? verifyOTP,
    TResult? Function(UpdateProfileEvent value)? updateProfile,
    TResult? Function(SessionChangedEvent value)? sessionChanged,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SignInEvent value)? signIn,
    TResult Function(SignOutEvent value)? signOut,
    TResult Function(VerifyOTPEvent value)? verifyOTP,
    TResult Function(UpdateProfileEvent value)? updateProfile,
    TResult Function(SessionChangedEvent value)? sessionChanged,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthEventCopyWith<$Res> {
  factory $AuthEventCopyWith(AuthEvent value, $Res Function(AuthEvent) then) =
      _$AuthEventCopyWithImpl<$Res, AuthEvent>;
}

/// @nodoc
class _$AuthEventCopyWithImpl<$Res, $Val extends AuthEvent>
    implements $AuthEventCopyWith<$Res> {
  _$AuthEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$SignInEventImplCopyWith<$Res> {
  factory _$$SignInEventImplCopyWith(
          _$SignInEventImpl value, $Res Function(_$SignInEventImpl) then) =
      __$$SignInEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String email, String? password});
}

/// @nodoc
class __$$SignInEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$SignInEventImpl>
    implements _$$SignInEventImplCopyWith<$Res> {
  __$$SignInEventImplCopyWithImpl(
      _$SignInEventImpl _value, $Res Function(_$SignInEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = freezed,
  }) {
    return _then(_$SignInEventImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: freezed == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SignInEventImpl implements SignInEvent {
  const _$SignInEventImpl({required this.email, this.password});

  @override
  final String email;
  @override
  final String? password;

  @override
  String toString() {
    return 'AuthEvent.signIn(email: $email, password: $password)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignInEventImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, password);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SignInEventImplCopyWith<_$SignInEventImpl> get copyWith =>
      __$$SignInEventImplCopyWithImpl<_$SignInEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email, String? password) signIn,
    required TResult Function() signOut,
    required TResult Function(String email, String token) verifyOTP,
    required TResult Function(String userId, Map<String, dynamic>? attributes)
        updateProfile,
    required TResult Function(Session? session) sessionChanged,
  }) {
    return signIn(email, password);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String? password)? signIn,
    TResult? Function()? signOut,
    TResult? Function(String email, String token)? verifyOTP,
    TResult? Function(String userId, Map<String, dynamic>? attributes)?
        updateProfile,
    TResult? Function(Session? session)? sessionChanged,
  }) {
    return signIn?.call(email, password);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String? password)? signIn,
    TResult Function()? signOut,
    TResult Function(String email, String token)? verifyOTP,
    TResult Function(String userId, Map<String, dynamic>? attributes)?
        updateProfile,
    TResult Function(Session? session)? sessionChanged,
    required TResult orElse(),
  }) {
    if (signIn != null) {
      return signIn(email, password);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SignInEvent value) signIn,
    required TResult Function(SignOutEvent value) signOut,
    required TResult Function(VerifyOTPEvent value) verifyOTP,
    required TResult Function(UpdateProfileEvent value) updateProfile,
    required TResult Function(SessionChangedEvent value) sessionChanged,
  }) {
    return signIn(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SignInEvent value)? signIn,
    TResult? Function(SignOutEvent value)? signOut,
    TResult? Function(VerifyOTPEvent value)? verifyOTP,
    TResult? Function(UpdateProfileEvent value)? updateProfile,
    TResult? Function(SessionChangedEvent value)? sessionChanged,
  }) {
    return signIn?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SignInEvent value)? signIn,
    TResult Function(SignOutEvent value)? signOut,
    TResult Function(VerifyOTPEvent value)? verifyOTP,
    TResult Function(UpdateProfileEvent value)? updateProfile,
    TResult Function(SessionChangedEvent value)? sessionChanged,
    required TResult orElse(),
  }) {
    if (signIn != null) {
      return signIn(this);
    }
    return orElse();
  }
}

abstract class SignInEvent implements AuthEvent {
  const factory SignInEvent(
      {required final String email,
      final String? password}) = _$SignInEventImpl;

  String get email;
  String? get password;
  @JsonKey(ignore: true)
  _$$SignInEventImplCopyWith<_$SignInEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SignOutEventImplCopyWith<$Res> {
  factory _$$SignOutEventImplCopyWith(
          _$SignOutEventImpl value, $Res Function(_$SignOutEventImpl) then) =
      __$$SignOutEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SignOutEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$SignOutEventImpl>
    implements _$$SignOutEventImplCopyWith<$Res> {
  __$$SignOutEventImplCopyWithImpl(
      _$SignOutEventImpl _value, $Res Function(_$SignOutEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$SignOutEventImpl implements SignOutEvent {
  const _$SignOutEventImpl();

  @override
  String toString() {
    return 'AuthEvent.signOut()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SignOutEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email, String? password) signIn,
    required TResult Function() signOut,
    required TResult Function(String email, String token) verifyOTP,
    required TResult Function(String userId, Map<String, dynamic>? attributes)
        updateProfile,
    required TResult Function(Session? session) sessionChanged,
  }) {
    return signOut();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String? password)? signIn,
    TResult? Function()? signOut,
    TResult? Function(String email, String token)? verifyOTP,
    TResult? Function(String userId, Map<String, dynamic>? attributes)?
        updateProfile,
    TResult? Function(Session? session)? sessionChanged,
  }) {
    return signOut?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String? password)? signIn,
    TResult Function()? signOut,
    TResult Function(String email, String token)? verifyOTP,
    TResult Function(String userId, Map<String, dynamic>? attributes)?
        updateProfile,
    TResult Function(Session? session)? sessionChanged,
    required TResult orElse(),
  }) {
    if (signOut != null) {
      return signOut();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SignInEvent value) signIn,
    required TResult Function(SignOutEvent value) signOut,
    required TResult Function(VerifyOTPEvent value) verifyOTP,
    required TResult Function(UpdateProfileEvent value) updateProfile,
    required TResult Function(SessionChangedEvent value) sessionChanged,
  }) {
    return signOut(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SignInEvent value)? signIn,
    TResult? Function(SignOutEvent value)? signOut,
    TResult? Function(VerifyOTPEvent value)? verifyOTP,
    TResult? Function(UpdateProfileEvent value)? updateProfile,
    TResult? Function(SessionChangedEvent value)? sessionChanged,
  }) {
    return signOut?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SignInEvent value)? signIn,
    TResult Function(SignOutEvent value)? signOut,
    TResult Function(VerifyOTPEvent value)? verifyOTP,
    TResult Function(UpdateProfileEvent value)? updateProfile,
    TResult Function(SessionChangedEvent value)? sessionChanged,
    required TResult orElse(),
  }) {
    if (signOut != null) {
      return signOut(this);
    }
    return orElse();
  }
}

abstract class SignOutEvent implements AuthEvent {
  const factory SignOutEvent() = _$SignOutEventImpl;
}

/// @nodoc
abstract class _$$VerifyOTPEventImplCopyWith<$Res> {
  factory _$$VerifyOTPEventImplCopyWith(_$VerifyOTPEventImpl value,
          $Res Function(_$VerifyOTPEventImpl) then) =
      __$$VerifyOTPEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String email, String token});
}

/// @nodoc
class __$$VerifyOTPEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$VerifyOTPEventImpl>
    implements _$$VerifyOTPEventImplCopyWith<$Res> {
  __$$VerifyOTPEventImplCopyWithImpl(
      _$VerifyOTPEventImpl _value, $Res Function(_$VerifyOTPEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? token = null,
  }) {
    return _then(_$VerifyOTPEventImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$VerifyOTPEventImpl implements VerifyOTPEvent {
  const _$VerifyOTPEventImpl({required this.email, required this.token});

  @override
  final String email;
  @override
  final String token;

  @override
  String toString() {
    return 'AuthEvent.verifyOTP(email: $email, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyOTPEventImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, token);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyOTPEventImplCopyWith<_$VerifyOTPEventImpl> get copyWith =>
      __$$VerifyOTPEventImplCopyWithImpl<_$VerifyOTPEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email, String? password) signIn,
    required TResult Function() signOut,
    required TResult Function(String email, String token) verifyOTP,
    required TResult Function(String userId, Map<String, dynamic>? attributes)
        updateProfile,
    required TResult Function(Session? session) sessionChanged,
  }) {
    return verifyOTP(email, token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String? password)? signIn,
    TResult? Function()? signOut,
    TResult? Function(String email, String token)? verifyOTP,
    TResult? Function(String userId, Map<String, dynamic>? attributes)?
        updateProfile,
    TResult? Function(Session? session)? sessionChanged,
  }) {
    return verifyOTP?.call(email, token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String? password)? signIn,
    TResult Function()? signOut,
    TResult Function(String email, String token)? verifyOTP,
    TResult Function(String userId, Map<String, dynamic>? attributes)?
        updateProfile,
    TResult Function(Session? session)? sessionChanged,
    required TResult orElse(),
  }) {
    if (verifyOTP != null) {
      return verifyOTP(email, token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SignInEvent value) signIn,
    required TResult Function(SignOutEvent value) signOut,
    required TResult Function(VerifyOTPEvent value) verifyOTP,
    required TResult Function(UpdateProfileEvent value) updateProfile,
    required TResult Function(SessionChangedEvent value) sessionChanged,
  }) {
    return verifyOTP(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SignInEvent value)? signIn,
    TResult? Function(SignOutEvent value)? signOut,
    TResult? Function(VerifyOTPEvent value)? verifyOTP,
    TResult? Function(UpdateProfileEvent value)? updateProfile,
    TResult? Function(SessionChangedEvent value)? sessionChanged,
  }) {
    return verifyOTP?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SignInEvent value)? signIn,
    TResult Function(SignOutEvent value)? signOut,
    TResult Function(VerifyOTPEvent value)? verifyOTP,
    TResult Function(UpdateProfileEvent value)? updateProfile,
    TResult Function(SessionChangedEvent value)? sessionChanged,
    required TResult orElse(),
  }) {
    if (verifyOTP != null) {
      return verifyOTP(this);
    }
    return orElse();
  }
}

abstract class VerifyOTPEvent implements AuthEvent {
  const factory VerifyOTPEvent(
      {required final String email,
      required final String token}) = _$VerifyOTPEventImpl;

  String get email;
  String get token;
  @JsonKey(ignore: true)
  _$$VerifyOTPEventImplCopyWith<_$VerifyOTPEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateProfileEventImplCopyWith<$Res> {
  factory _$$UpdateProfileEventImplCopyWith(_$UpdateProfileEventImpl value,
          $Res Function(_$UpdateProfileEventImpl) then) =
      __$$UpdateProfileEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String userId, Map<String, dynamic>? attributes});
}

/// @nodoc
class __$$UpdateProfileEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$UpdateProfileEventImpl>
    implements _$$UpdateProfileEventImplCopyWith<$Res> {
  __$$UpdateProfileEventImplCopyWithImpl(_$UpdateProfileEventImpl _value,
      $Res Function(_$UpdateProfileEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? attributes = freezed,
  }) {
    return _then(_$UpdateProfileEventImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      attributes: freezed == attributes
          ? _value._attributes
          : attributes // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc

class _$UpdateProfileEventImpl implements UpdateProfileEvent {
  const _$UpdateProfileEventImpl(
      {required this.userId, final Map<String, dynamic>? attributes})
      : _attributes = attributes;

  @override
  final String userId;
  final Map<String, dynamic>? _attributes;
  @override
  Map<String, dynamic>? get attributes {
    final value = _attributes;
    if (value == null) return null;
    if (_attributes is EqualUnmodifiableMapView) return _attributes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'AuthEvent.updateProfile(userId: $userId, attributes: $attributes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateProfileEventImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            const DeepCollectionEquality()
                .equals(other._attributes, _attributes));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, userId, const DeepCollectionEquality().hash(_attributes));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateProfileEventImplCopyWith<_$UpdateProfileEventImpl> get copyWith =>
      __$$UpdateProfileEventImplCopyWithImpl<_$UpdateProfileEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email, String? password) signIn,
    required TResult Function() signOut,
    required TResult Function(String email, String token) verifyOTP,
    required TResult Function(String userId, Map<String, dynamic>? attributes)
        updateProfile,
    required TResult Function(Session? session) sessionChanged,
  }) {
    return updateProfile(userId, attributes);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String? password)? signIn,
    TResult? Function()? signOut,
    TResult? Function(String email, String token)? verifyOTP,
    TResult? Function(String userId, Map<String, dynamic>? attributes)?
        updateProfile,
    TResult? Function(Session? session)? sessionChanged,
  }) {
    return updateProfile?.call(userId, attributes);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String? password)? signIn,
    TResult Function()? signOut,
    TResult Function(String email, String token)? verifyOTP,
    TResult Function(String userId, Map<String, dynamic>? attributes)?
        updateProfile,
    TResult Function(Session? session)? sessionChanged,
    required TResult orElse(),
  }) {
    if (updateProfile != null) {
      return updateProfile(userId, attributes);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SignInEvent value) signIn,
    required TResult Function(SignOutEvent value) signOut,
    required TResult Function(VerifyOTPEvent value) verifyOTP,
    required TResult Function(UpdateProfileEvent value) updateProfile,
    required TResult Function(SessionChangedEvent value) sessionChanged,
  }) {
    return updateProfile(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SignInEvent value)? signIn,
    TResult? Function(SignOutEvent value)? signOut,
    TResult? Function(VerifyOTPEvent value)? verifyOTP,
    TResult? Function(UpdateProfileEvent value)? updateProfile,
    TResult? Function(SessionChangedEvent value)? sessionChanged,
  }) {
    return updateProfile?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SignInEvent value)? signIn,
    TResult Function(SignOutEvent value)? signOut,
    TResult Function(VerifyOTPEvent value)? verifyOTP,
    TResult Function(UpdateProfileEvent value)? updateProfile,
    TResult Function(SessionChangedEvent value)? sessionChanged,
    required TResult orElse(),
  }) {
    if (updateProfile != null) {
      return updateProfile(this);
    }
    return orElse();
  }
}

abstract class UpdateProfileEvent implements AuthEvent {
  const factory UpdateProfileEvent(
      {required final String userId,
      final Map<String, dynamic>? attributes}) = _$UpdateProfileEventImpl;

  String get userId;
  Map<String, dynamic>? get attributes;
  @JsonKey(ignore: true)
  _$$UpdateProfileEventImplCopyWith<_$UpdateProfileEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SessionChangedEventImplCopyWith<$Res> {
  factory _$$SessionChangedEventImplCopyWith(_$SessionChangedEventImpl value,
          $Res Function(_$SessionChangedEventImpl) then) =
      __$$SessionChangedEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Session? session});
}

/// @nodoc
class __$$SessionChangedEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$SessionChangedEventImpl>
    implements _$$SessionChangedEventImplCopyWith<$Res> {
  __$$SessionChangedEventImplCopyWithImpl(_$SessionChangedEventImpl _value,
      $Res Function(_$SessionChangedEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? session = freezed,
  }) {
    return _then(_$SessionChangedEventImpl(
      session: freezed == session
          ? _value.session
          : session // ignore: cast_nullable_to_non_nullable
              as Session?,
    ));
  }
}

/// @nodoc

class _$SessionChangedEventImpl implements SessionChangedEvent {
  const _$SessionChangedEventImpl({this.session});

  @override
  final Session? session;

  @override
  String toString() {
    return 'AuthEvent.sessionChanged(session: $session)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionChangedEventImpl &&
            (identical(other.session, session) || other.session == session));
  }

  @override
  int get hashCode => Object.hash(runtimeType, session);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionChangedEventImplCopyWith<_$SessionChangedEventImpl> get copyWith =>
      __$$SessionChangedEventImplCopyWithImpl<_$SessionChangedEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email, String? password) signIn,
    required TResult Function() signOut,
    required TResult Function(String email, String token) verifyOTP,
    required TResult Function(String userId, Map<String, dynamic>? attributes)
        updateProfile,
    required TResult Function(Session? session) sessionChanged,
  }) {
    return sessionChanged(session);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String? password)? signIn,
    TResult? Function()? signOut,
    TResult? Function(String email, String token)? verifyOTP,
    TResult? Function(String userId, Map<String, dynamic>? attributes)?
        updateProfile,
    TResult? Function(Session? session)? sessionChanged,
  }) {
    return sessionChanged?.call(session);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String? password)? signIn,
    TResult Function()? signOut,
    TResult Function(String email, String token)? verifyOTP,
    TResult Function(String userId, Map<String, dynamic>? attributes)?
        updateProfile,
    TResult Function(Session? session)? sessionChanged,
    required TResult orElse(),
  }) {
    if (sessionChanged != null) {
      return sessionChanged(session);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SignInEvent value) signIn,
    required TResult Function(SignOutEvent value) signOut,
    required TResult Function(VerifyOTPEvent value) verifyOTP,
    required TResult Function(UpdateProfileEvent value) updateProfile,
    required TResult Function(SessionChangedEvent value) sessionChanged,
  }) {
    return sessionChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SignInEvent value)? signIn,
    TResult? Function(SignOutEvent value)? signOut,
    TResult? Function(VerifyOTPEvent value)? verifyOTP,
    TResult? Function(UpdateProfileEvent value)? updateProfile,
    TResult? Function(SessionChangedEvent value)? sessionChanged,
  }) {
    return sessionChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SignInEvent value)? signIn,
    TResult Function(SignOutEvent value)? signOut,
    TResult Function(VerifyOTPEvent value)? verifyOTP,
    TResult Function(UpdateProfileEvent value)? updateProfile,
    TResult Function(SessionChangedEvent value)? sessionChanged,
    required TResult orElse(),
  }) {
    if (sessionChanged != null) {
      return sessionChanged(this);
    }
    return orElse();
  }
}

abstract class SessionChangedEvent implements AuthEvent {
  const factory SessionChangedEvent({final Session? session}) =
      _$SessionChangedEventImpl;

  Session? get session;
  @JsonKey(ignore: true)
  _$$SessionChangedEventImplCopyWith<_$SessionChangedEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
