// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserProfileState _$UserProfileStateFromJson(Map<String, dynamic> json) {
  return _UserProfileState.fromJson(json);
}

/// @nodoc
mixin _$UserProfileState {
  ProfileModel? get profile => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isUpdating => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  DateTime? get lastUpdated => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserProfileStateCopyWith<UserProfileState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProfileStateCopyWith<$Res> {
  factory $UserProfileStateCopyWith(
          UserProfileState value, $Res Function(UserProfileState) then) =
      _$UserProfileStateCopyWithImpl<$Res, UserProfileState>;
  @useResult
  $Res call(
      {ProfileModel? profile,
      bool isLoading,
      bool isUpdating,
      String? error,
      DateTime? lastUpdated});
}

/// @nodoc
class _$UserProfileStateCopyWithImpl<$Res, $Val extends UserProfileState>
    implements $UserProfileStateCopyWith<$Res> {
  _$UserProfileStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profile = freezed,
    Object? isLoading = null,
    Object? isUpdating = null,
    Object? error = freezed,
    Object? lastUpdated = freezed,
  }) {
    return _then(_value.copyWith(
      profile: freezed == profile
          ? _value.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as ProfileModel?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isUpdating: null == isUpdating
          ? _value.isUpdating
          : isUpdating // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserProfileStateImplCopyWith<$Res>
    implements $UserProfileStateCopyWith<$Res> {
  factory _$$UserProfileStateImplCopyWith(_$UserProfileStateImpl value,
          $Res Function(_$UserProfileStateImpl) then) =
      __$$UserProfileStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {ProfileModel? profile,
      bool isLoading,
      bool isUpdating,
      String? error,
      DateTime? lastUpdated});
}

/// @nodoc
class __$$UserProfileStateImplCopyWithImpl<$Res>
    extends _$UserProfileStateCopyWithImpl<$Res, _$UserProfileStateImpl>
    implements _$$UserProfileStateImplCopyWith<$Res> {
  __$$UserProfileStateImplCopyWithImpl(_$UserProfileStateImpl _value,
      $Res Function(_$UserProfileStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profile = freezed,
    Object? isLoading = null,
    Object? isUpdating = null,
    Object? error = freezed,
    Object? lastUpdated = freezed,
  }) {
    return _then(_$UserProfileStateImpl(
      profile: freezed == profile
          ? _value.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as ProfileModel?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isUpdating: null == isUpdating
          ? _value.isUpdating
          : isUpdating // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserProfileStateImpl implements _UserProfileState {
  const _$UserProfileStateImpl(
      {this.profile = null,
      this.isLoading = false,
      this.isUpdating = false,
      this.error = null,
      this.lastUpdated = null});

  factory _$UserProfileStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserProfileStateImplFromJson(json);

  @override
  @JsonKey()
  final ProfileModel? profile;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isUpdating;
  @override
  @JsonKey()
  final String? error;
  @override
  @JsonKey()
  final DateTime? lastUpdated;

  @override
  String toString() {
    return 'UserProfileState(profile: $profile, isLoading: $isLoading, isUpdating: $isUpdating, error: $error, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserProfileStateImpl &&
            (identical(other.profile, profile) || other.profile == profile) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isUpdating, isUpdating) ||
                other.isUpdating == isUpdating) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, profile, isLoading, isUpdating, error, lastUpdated);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserProfileStateImplCopyWith<_$UserProfileStateImpl> get copyWith =>
      __$$UserProfileStateImplCopyWithImpl<_$UserProfileStateImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserProfileStateImplToJson(
      this,
    );
  }
}

abstract class _UserProfileState implements UserProfileState {
  const factory _UserProfileState(
      {final ProfileModel? profile,
      final bool isLoading,
      final bool isUpdating,
      final String? error,
      final DateTime? lastUpdated}) = _$UserProfileStateImpl;

  factory _UserProfileState.fromJson(Map<String, dynamic> json) =
      _$UserProfileStateImpl.fromJson;

  @override
  ProfileModel? get profile;
  @override
  bool get isLoading;
  @override
  bool get isUpdating;
  @override
  String? get error;
  @override
  DateTime? get lastUpdated;
  @override
  @JsonKey(ignore: true)
  _$$UserProfileStateImplCopyWith<_$UserProfileStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$UserProfileEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function(Map<String, dynamic> data) update,
    required TResult Function() refresh,
    required TResult Function() clear,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function(Map<String, dynamic> data)? update,
    TResult? Function()? refresh,
    TResult? Function()? clear,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function(Map<String, dynamic> data)? update,
    TResult Function()? refresh,
    TResult Function()? clear,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadUserProfileEvent value) load,
    required TResult Function(UpdateUserProfileEvent value) update,
    required TResult Function(RefreshUserProfileEvent value) refresh,
    required TResult Function(ClearUserProfileEvent value) clear,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadUserProfileEvent value)? load,
    TResult? Function(UpdateUserProfileEvent value)? update,
    TResult? Function(RefreshUserProfileEvent value)? refresh,
    TResult? Function(ClearUserProfileEvent value)? clear,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadUserProfileEvent value)? load,
    TResult Function(UpdateUserProfileEvent value)? update,
    TResult Function(RefreshUserProfileEvent value)? refresh,
    TResult Function(ClearUserProfileEvent value)? clear,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProfileEventCopyWith<$Res> {
  factory $UserProfileEventCopyWith(
          UserProfileEvent value, $Res Function(UserProfileEvent) then) =
      _$UserProfileEventCopyWithImpl<$Res, UserProfileEvent>;
}

/// @nodoc
class _$UserProfileEventCopyWithImpl<$Res, $Val extends UserProfileEvent>
    implements $UserProfileEventCopyWith<$Res> {
  _$UserProfileEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$LoadUserProfileEventImplCopyWith<$Res> {
  factory _$$LoadUserProfileEventImplCopyWith(_$LoadUserProfileEventImpl value,
          $Res Function(_$LoadUserProfileEventImpl) then) =
      __$$LoadUserProfileEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadUserProfileEventImplCopyWithImpl<$Res>
    extends _$UserProfileEventCopyWithImpl<$Res, _$LoadUserProfileEventImpl>
    implements _$$LoadUserProfileEventImplCopyWith<$Res> {
  __$$LoadUserProfileEventImplCopyWithImpl(_$LoadUserProfileEventImpl _value,
      $Res Function(_$LoadUserProfileEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadUserProfileEventImpl implements LoadUserProfileEvent {
  const _$LoadUserProfileEventImpl();

  @override
  String toString() {
    return 'UserProfileEvent.load()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadUserProfileEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function(Map<String, dynamic> data) update,
    required TResult Function() refresh,
    required TResult Function() clear,
  }) {
    return load();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function(Map<String, dynamic> data)? update,
    TResult? Function()? refresh,
    TResult? Function()? clear,
  }) {
    return load?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function(Map<String, dynamic> data)? update,
    TResult Function()? refresh,
    TResult Function()? clear,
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
    required TResult Function(LoadUserProfileEvent value) load,
    required TResult Function(UpdateUserProfileEvent value) update,
    required TResult Function(RefreshUserProfileEvent value) refresh,
    required TResult Function(ClearUserProfileEvent value) clear,
  }) {
    return load(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadUserProfileEvent value)? load,
    TResult? Function(UpdateUserProfileEvent value)? update,
    TResult? Function(RefreshUserProfileEvent value)? refresh,
    TResult? Function(ClearUserProfileEvent value)? clear,
  }) {
    return load?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadUserProfileEvent value)? load,
    TResult Function(UpdateUserProfileEvent value)? update,
    TResult Function(RefreshUserProfileEvent value)? refresh,
    TResult Function(ClearUserProfileEvent value)? clear,
    required TResult orElse(),
  }) {
    if (load != null) {
      return load(this);
    }
    return orElse();
  }
}

abstract class LoadUserProfileEvent implements UserProfileEvent {
  const factory LoadUserProfileEvent() = _$LoadUserProfileEventImpl;
}

/// @nodoc
abstract class _$$UpdateUserProfileEventImplCopyWith<$Res> {
  factory _$$UpdateUserProfileEventImplCopyWith(
          _$UpdateUserProfileEventImpl value,
          $Res Function(_$UpdateUserProfileEventImpl) then) =
      __$$UpdateUserProfileEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Map<String, dynamic> data});
}

/// @nodoc
class __$$UpdateUserProfileEventImplCopyWithImpl<$Res>
    extends _$UserProfileEventCopyWithImpl<$Res, _$UpdateUserProfileEventImpl>
    implements _$$UpdateUserProfileEventImplCopyWith<$Res> {
  __$$UpdateUserProfileEventImplCopyWithImpl(
      _$UpdateUserProfileEventImpl _value,
      $Res Function(_$UpdateUserProfileEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$UpdateUserProfileEventImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc

class _$UpdateUserProfileEventImpl implements UpdateUserProfileEvent {
  const _$UpdateUserProfileEventImpl({required final Map<String, dynamic> data})
      : _data = data;

  final Map<String, dynamic> _data;
  @override
  Map<String, dynamic> get data {
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_data);
  }

  @override
  String toString() {
    return 'UserProfileEvent.update(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateUserProfileEventImpl &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateUserProfileEventImplCopyWith<_$UpdateUserProfileEventImpl>
      get copyWith => __$$UpdateUserProfileEventImplCopyWithImpl<
          _$UpdateUserProfileEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function(Map<String, dynamic> data) update,
    required TResult Function() refresh,
    required TResult Function() clear,
  }) {
    return update(data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function(Map<String, dynamic> data)? update,
    TResult? Function()? refresh,
    TResult? Function()? clear,
  }) {
    return update?.call(data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function(Map<String, dynamic> data)? update,
    TResult Function()? refresh,
    TResult Function()? clear,
    required TResult orElse(),
  }) {
    if (update != null) {
      return update(data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadUserProfileEvent value) load,
    required TResult Function(UpdateUserProfileEvent value) update,
    required TResult Function(RefreshUserProfileEvent value) refresh,
    required TResult Function(ClearUserProfileEvent value) clear,
  }) {
    return update(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadUserProfileEvent value)? load,
    TResult? Function(UpdateUserProfileEvent value)? update,
    TResult? Function(RefreshUserProfileEvent value)? refresh,
    TResult? Function(ClearUserProfileEvent value)? clear,
  }) {
    return update?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadUserProfileEvent value)? load,
    TResult Function(UpdateUserProfileEvent value)? update,
    TResult Function(RefreshUserProfileEvent value)? refresh,
    TResult Function(ClearUserProfileEvent value)? clear,
    required TResult orElse(),
  }) {
    if (update != null) {
      return update(this);
    }
    return orElse();
  }
}

abstract class UpdateUserProfileEvent implements UserProfileEvent {
  const factory UpdateUserProfileEvent(
          {required final Map<String, dynamic> data}) =
      _$UpdateUserProfileEventImpl;

  Map<String, dynamic> get data;
  @JsonKey(ignore: true)
  _$$UpdateUserProfileEventImplCopyWith<_$UpdateUserProfileEventImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RefreshUserProfileEventImplCopyWith<$Res> {
  factory _$$RefreshUserProfileEventImplCopyWith(
          _$RefreshUserProfileEventImpl value,
          $Res Function(_$RefreshUserProfileEventImpl) then) =
      __$$RefreshUserProfileEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RefreshUserProfileEventImplCopyWithImpl<$Res>
    extends _$UserProfileEventCopyWithImpl<$Res, _$RefreshUserProfileEventImpl>
    implements _$$RefreshUserProfileEventImplCopyWith<$Res> {
  __$$RefreshUserProfileEventImplCopyWithImpl(
      _$RefreshUserProfileEventImpl _value,
      $Res Function(_$RefreshUserProfileEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$RefreshUserProfileEventImpl implements RefreshUserProfileEvent {
  const _$RefreshUserProfileEventImpl();

  @override
  String toString() {
    return 'UserProfileEvent.refresh()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RefreshUserProfileEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function(Map<String, dynamic> data) update,
    required TResult Function() refresh,
    required TResult Function() clear,
  }) {
    return refresh();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function(Map<String, dynamic> data)? update,
    TResult? Function()? refresh,
    TResult? Function()? clear,
  }) {
    return refresh?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function(Map<String, dynamic> data)? update,
    TResult Function()? refresh,
    TResult Function()? clear,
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
    required TResult Function(LoadUserProfileEvent value) load,
    required TResult Function(UpdateUserProfileEvent value) update,
    required TResult Function(RefreshUserProfileEvent value) refresh,
    required TResult Function(ClearUserProfileEvent value) clear,
  }) {
    return refresh(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadUserProfileEvent value)? load,
    TResult? Function(UpdateUserProfileEvent value)? update,
    TResult? Function(RefreshUserProfileEvent value)? refresh,
    TResult? Function(ClearUserProfileEvent value)? clear,
  }) {
    return refresh?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadUserProfileEvent value)? load,
    TResult Function(UpdateUserProfileEvent value)? update,
    TResult Function(RefreshUserProfileEvent value)? refresh,
    TResult Function(ClearUserProfileEvent value)? clear,
    required TResult orElse(),
  }) {
    if (refresh != null) {
      return refresh(this);
    }
    return orElse();
  }
}

abstract class RefreshUserProfileEvent implements UserProfileEvent {
  const factory RefreshUserProfileEvent() = _$RefreshUserProfileEventImpl;
}

/// @nodoc
abstract class _$$ClearUserProfileEventImplCopyWith<$Res> {
  factory _$$ClearUserProfileEventImplCopyWith(
          _$ClearUserProfileEventImpl value,
          $Res Function(_$ClearUserProfileEventImpl) then) =
      __$$ClearUserProfileEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearUserProfileEventImplCopyWithImpl<$Res>
    extends _$UserProfileEventCopyWithImpl<$Res, _$ClearUserProfileEventImpl>
    implements _$$ClearUserProfileEventImplCopyWith<$Res> {
  __$$ClearUserProfileEventImplCopyWithImpl(_$ClearUserProfileEventImpl _value,
      $Res Function(_$ClearUserProfileEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ClearUserProfileEventImpl implements ClearUserProfileEvent {
  const _$ClearUserProfileEventImpl();

  @override
  String toString() {
    return 'UserProfileEvent.clear()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClearUserProfileEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function(Map<String, dynamic> data) update,
    required TResult Function() refresh,
    required TResult Function() clear,
  }) {
    return clear();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function(Map<String, dynamic> data)? update,
    TResult? Function()? refresh,
    TResult? Function()? clear,
  }) {
    return clear?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function(Map<String, dynamic> data)? update,
    TResult Function()? refresh,
    TResult Function()? clear,
    required TResult orElse(),
  }) {
    if (clear != null) {
      return clear();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadUserProfileEvent value) load,
    required TResult Function(UpdateUserProfileEvent value) update,
    required TResult Function(RefreshUserProfileEvent value) refresh,
    required TResult Function(ClearUserProfileEvent value) clear,
  }) {
    return clear(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadUserProfileEvent value)? load,
    TResult? Function(UpdateUserProfileEvent value)? update,
    TResult? Function(RefreshUserProfileEvent value)? refresh,
    TResult? Function(ClearUserProfileEvent value)? clear,
  }) {
    return clear?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadUserProfileEvent value)? load,
    TResult Function(UpdateUserProfileEvent value)? update,
    TResult Function(RefreshUserProfileEvent value)? refresh,
    TResult Function(ClearUserProfileEvent value)? clear,
    required TResult orElse(),
  }) {
    if (clear != null) {
      return clear(this);
    }
    return orElse();
  }
}

abstract class ClearUserProfileEvent implements UserProfileEvent {
  const factory ClearUserProfileEvent() = _$ClearUserProfileEventImpl;
}
