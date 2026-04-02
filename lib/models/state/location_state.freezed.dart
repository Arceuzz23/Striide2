// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LocationState _$LocationStateFromJson(Map<String, dynamic> json) {
  return _LocationState.fromJson(json);
}

/// @nodoc
mixin _$LocationState {
  @JsonKey(includeFromJson: false, includeToJson: false)
  gl.Position? get currentPosition => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  mp.Position? get mapPosition => throw _privateConstructorUsedError;
  String? get currentAddress => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get hasPermission => throw _privateConstructorUsedError;
  bool get isLocationServiceEnabled => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  DateTime? get lastUpdated => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LocationStateCopyWith<LocationState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationStateCopyWith<$Res> {
  factory $LocationStateCopyWith(
          LocationState value, $Res Function(LocationState) then) =
      _$LocationStateCopyWithImpl<$Res, LocationState>;
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false)
      gl.Position? currentPosition,
      @JsonKey(includeFromJson: false, includeToJson: false)
      mp.Position? mapPosition,
      String? currentAddress,
      bool isLoading,
      bool hasPermission,
      bool isLocationServiceEnabled,
      String? error,
      DateTime? lastUpdated});
}

/// @nodoc
class _$LocationStateCopyWithImpl<$Res, $Val extends LocationState>
    implements $LocationStateCopyWith<$Res> {
  _$LocationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPosition = freezed,
    Object? mapPosition = freezed,
    Object? currentAddress = freezed,
    Object? isLoading = null,
    Object? hasPermission = null,
    Object? isLocationServiceEnabled = null,
    Object? error = freezed,
    Object? lastUpdated = freezed,
  }) {
    return _then(_value.copyWith(
      currentPosition: freezed == currentPosition
          ? _value.currentPosition
          : currentPosition // ignore: cast_nullable_to_non_nullable
              as gl.Position?,
      mapPosition: freezed == mapPosition
          ? _value.mapPosition
          : mapPosition // ignore: cast_nullable_to_non_nullable
              as mp.Position?,
      currentAddress: freezed == currentAddress
          ? _value.currentAddress
          : currentAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      hasPermission: null == hasPermission
          ? _value.hasPermission
          : hasPermission // ignore: cast_nullable_to_non_nullable
              as bool,
      isLocationServiceEnabled: null == isLocationServiceEnabled
          ? _value.isLocationServiceEnabled
          : isLocationServiceEnabled // ignore: cast_nullable_to_non_nullable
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
abstract class _$$LocationStateImplCopyWith<$Res>
    implements $LocationStateCopyWith<$Res> {
  factory _$$LocationStateImplCopyWith(
          _$LocationStateImpl value, $Res Function(_$LocationStateImpl) then) =
      __$$LocationStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false)
      gl.Position? currentPosition,
      @JsonKey(includeFromJson: false, includeToJson: false)
      mp.Position? mapPosition,
      String? currentAddress,
      bool isLoading,
      bool hasPermission,
      bool isLocationServiceEnabled,
      String? error,
      DateTime? lastUpdated});
}

/// @nodoc
class __$$LocationStateImplCopyWithImpl<$Res>
    extends _$LocationStateCopyWithImpl<$Res, _$LocationStateImpl>
    implements _$$LocationStateImplCopyWith<$Res> {
  __$$LocationStateImplCopyWithImpl(
      _$LocationStateImpl _value, $Res Function(_$LocationStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPosition = freezed,
    Object? mapPosition = freezed,
    Object? currentAddress = freezed,
    Object? isLoading = null,
    Object? hasPermission = null,
    Object? isLocationServiceEnabled = null,
    Object? error = freezed,
    Object? lastUpdated = freezed,
  }) {
    return _then(_$LocationStateImpl(
      currentPosition: freezed == currentPosition
          ? _value.currentPosition
          : currentPosition // ignore: cast_nullable_to_non_nullable
              as gl.Position?,
      mapPosition: freezed == mapPosition
          ? _value.mapPosition
          : mapPosition // ignore: cast_nullable_to_non_nullable
              as mp.Position?,
      currentAddress: freezed == currentAddress
          ? _value.currentAddress
          : currentAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      hasPermission: null == hasPermission
          ? _value.hasPermission
          : hasPermission // ignore: cast_nullable_to_non_nullable
              as bool,
      isLocationServiceEnabled: null == isLocationServiceEnabled
          ? _value.isLocationServiceEnabled
          : isLocationServiceEnabled // ignore: cast_nullable_to_non_nullable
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
class _$LocationStateImpl implements _LocationState {
  const _$LocationStateImpl(
      {@JsonKey(includeFromJson: false, includeToJson: false)
      this.currentPosition = null,
      @JsonKey(includeFromJson: false, includeToJson: false)
      this.mapPosition = null,
      this.currentAddress = null,
      this.isLoading = false,
      this.hasPermission = false,
      this.isLocationServiceEnabled = false,
      this.error = null,
      this.lastUpdated = null});

  factory _$LocationStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationStateImplFromJson(json);

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final gl.Position? currentPosition;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final mp.Position? mapPosition;
  @override
  @JsonKey()
  final String? currentAddress;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool hasPermission;
  @override
  @JsonKey()
  final bool isLocationServiceEnabled;
  @override
  @JsonKey()
  final String? error;
  @override
  @JsonKey()
  final DateTime? lastUpdated;

  @override
  String toString() {
    return 'LocationState(currentPosition: $currentPosition, mapPosition: $mapPosition, currentAddress: $currentAddress, isLoading: $isLoading, hasPermission: $hasPermission, isLocationServiceEnabled: $isLocationServiceEnabled, error: $error, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationStateImpl &&
            (identical(other.currentPosition, currentPosition) ||
                other.currentPosition == currentPosition) &&
            const DeepCollectionEquality()
                .equals(other.mapPosition, mapPosition) &&
            (identical(other.currentAddress, currentAddress) ||
                other.currentAddress == currentAddress) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.hasPermission, hasPermission) ||
                other.hasPermission == hasPermission) &&
            (identical(
                    other.isLocationServiceEnabled, isLocationServiceEnabled) ||
                other.isLocationServiceEnabled == isLocationServiceEnabled) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      currentPosition,
      const DeepCollectionEquality().hash(mapPosition),
      currentAddress,
      isLoading,
      hasPermission,
      isLocationServiceEnabled,
      error,
      lastUpdated);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationStateImplCopyWith<_$LocationStateImpl> get copyWith =>
      __$$LocationStateImplCopyWithImpl<_$LocationStateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationStateImplToJson(
      this,
    );
  }
}

abstract class _LocationState implements LocationState {
  const factory _LocationState(
      {@JsonKey(includeFromJson: false, includeToJson: false)
      final gl.Position? currentPosition,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final mp.Position? mapPosition,
      final String? currentAddress,
      final bool isLoading,
      final bool hasPermission,
      final bool isLocationServiceEnabled,
      final String? error,
      final DateTime? lastUpdated}) = _$LocationStateImpl;

  factory _LocationState.fromJson(Map<String, dynamic> json) =
      _$LocationStateImpl.fromJson;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  gl.Position? get currentPosition;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  mp.Position? get mapPosition;
  @override
  String? get currentAddress;
  @override
  bool get isLoading;
  @override
  bool get hasPermission;
  @override
  bool get isLocationServiceEnabled;
  @override
  String? get error;
  @override
  DateTime? get lastUpdated;
  @override
  @JsonKey(ignore: true)
  _$$LocationStateImplCopyWith<_$LocationStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$LocationEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getCurrentLocation,
    required TResult Function(mp.Position position) updateMapPosition,
    required TResult Function(double latitude, double longitude) geocodeAddress,
    required TResult Function() requestPermission,
    required TResult Function() checkServiceStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getCurrentLocation,
    TResult? Function(mp.Position position)? updateMapPosition,
    TResult? Function(double latitude, double longitude)? geocodeAddress,
    TResult? Function()? requestPermission,
    TResult? Function()? checkServiceStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getCurrentLocation,
    TResult Function(mp.Position position)? updateMapPosition,
    TResult Function(double latitude, double longitude)? geocodeAddress,
    TResult Function()? requestPermission,
    TResult Function()? checkServiceStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetCurrentLocationEvent value) getCurrentLocation,
    required TResult Function(UpdateMapPositionEvent value) updateMapPosition,
    required TResult Function(GeocodeAddressEvent value) geocodeAddress,
    required TResult Function(RequestPermissionEvent value) requestPermission,
    required TResult Function(CheckServiceStatusEvent value) checkServiceStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetCurrentLocationEvent value)? getCurrentLocation,
    TResult? Function(UpdateMapPositionEvent value)? updateMapPosition,
    TResult? Function(GeocodeAddressEvent value)? geocodeAddress,
    TResult? Function(RequestPermissionEvent value)? requestPermission,
    TResult? Function(CheckServiceStatusEvent value)? checkServiceStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetCurrentLocationEvent value)? getCurrentLocation,
    TResult Function(UpdateMapPositionEvent value)? updateMapPosition,
    TResult Function(GeocodeAddressEvent value)? geocodeAddress,
    TResult Function(RequestPermissionEvent value)? requestPermission,
    TResult Function(CheckServiceStatusEvent value)? checkServiceStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationEventCopyWith<$Res> {
  factory $LocationEventCopyWith(
          LocationEvent value, $Res Function(LocationEvent) then) =
      _$LocationEventCopyWithImpl<$Res, LocationEvent>;
}

/// @nodoc
class _$LocationEventCopyWithImpl<$Res, $Val extends LocationEvent>
    implements $LocationEventCopyWith<$Res> {
  _$LocationEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$GetCurrentLocationEventImplCopyWith<$Res> {
  factory _$$GetCurrentLocationEventImplCopyWith(
          _$GetCurrentLocationEventImpl value,
          $Res Function(_$GetCurrentLocationEventImpl) then) =
      __$$GetCurrentLocationEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetCurrentLocationEventImplCopyWithImpl<$Res>
    extends _$LocationEventCopyWithImpl<$Res, _$GetCurrentLocationEventImpl>
    implements _$$GetCurrentLocationEventImplCopyWith<$Res> {
  __$$GetCurrentLocationEventImplCopyWithImpl(
      _$GetCurrentLocationEventImpl _value,
      $Res Function(_$GetCurrentLocationEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$GetCurrentLocationEventImpl implements GetCurrentLocationEvent {
  const _$GetCurrentLocationEventImpl();

  @override
  String toString() {
    return 'LocationEvent.getCurrentLocation()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetCurrentLocationEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getCurrentLocation,
    required TResult Function(mp.Position position) updateMapPosition,
    required TResult Function(double latitude, double longitude) geocodeAddress,
    required TResult Function() requestPermission,
    required TResult Function() checkServiceStatus,
  }) {
    return getCurrentLocation();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getCurrentLocation,
    TResult? Function(mp.Position position)? updateMapPosition,
    TResult? Function(double latitude, double longitude)? geocodeAddress,
    TResult? Function()? requestPermission,
    TResult? Function()? checkServiceStatus,
  }) {
    return getCurrentLocation?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getCurrentLocation,
    TResult Function(mp.Position position)? updateMapPosition,
    TResult Function(double latitude, double longitude)? geocodeAddress,
    TResult Function()? requestPermission,
    TResult Function()? checkServiceStatus,
    required TResult orElse(),
  }) {
    if (getCurrentLocation != null) {
      return getCurrentLocation();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetCurrentLocationEvent value) getCurrentLocation,
    required TResult Function(UpdateMapPositionEvent value) updateMapPosition,
    required TResult Function(GeocodeAddressEvent value) geocodeAddress,
    required TResult Function(RequestPermissionEvent value) requestPermission,
    required TResult Function(CheckServiceStatusEvent value) checkServiceStatus,
  }) {
    return getCurrentLocation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetCurrentLocationEvent value)? getCurrentLocation,
    TResult? Function(UpdateMapPositionEvent value)? updateMapPosition,
    TResult? Function(GeocodeAddressEvent value)? geocodeAddress,
    TResult? Function(RequestPermissionEvent value)? requestPermission,
    TResult? Function(CheckServiceStatusEvent value)? checkServiceStatus,
  }) {
    return getCurrentLocation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetCurrentLocationEvent value)? getCurrentLocation,
    TResult Function(UpdateMapPositionEvent value)? updateMapPosition,
    TResult Function(GeocodeAddressEvent value)? geocodeAddress,
    TResult Function(RequestPermissionEvent value)? requestPermission,
    TResult Function(CheckServiceStatusEvent value)? checkServiceStatus,
    required TResult orElse(),
  }) {
    if (getCurrentLocation != null) {
      return getCurrentLocation(this);
    }
    return orElse();
  }
}

abstract class GetCurrentLocationEvent implements LocationEvent {
  const factory GetCurrentLocationEvent() = _$GetCurrentLocationEventImpl;
}

/// @nodoc
abstract class _$$UpdateMapPositionEventImplCopyWith<$Res> {
  factory _$$UpdateMapPositionEventImplCopyWith(
          _$UpdateMapPositionEventImpl value,
          $Res Function(_$UpdateMapPositionEventImpl) then) =
      __$$UpdateMapPositionEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({mp.Position position});
}

/// @nodoc
class __$$UpdateMapPositionEventImplCopyWithImpl<$Res>
    extends _$LocationEventCopyWithImpl<$Res, _$UpdateMapPositionEventImpl>
    implements _$$UpdateMapPositionEventImplCopyWith<$Res> {
  __$$UpdateMapPositionEventImplCopyWithImpl(
      _$UpdateMapPositionEventImpl _value,
      $Res Function(_$UpdateMapPositionEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? position = null,
  }) {
    return _then(_$UpdateMapPositionEventImpl(
      position: null == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as mp.Position,
    ));
  }
}

/// @nodoc

class _$UpdateMapPositionEventImpl implements UpdateMapPositionEvent {
  const _$UpdateMapPositionEventImpl({required this.position});

  @override
  final mp.Position position;

  @override
  String toString() {
    return 'LocationEvent.updateMapPosition(position: $position)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateMapPositionEventImpl &&
            const DeepCollectionEquality().equals(other.position, position));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(position));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateMapPositionEventImplCopyWith<_$UpdateMapPositionEventImpl>
      get copyWith => __$$UpdateMapPositionEventImplCopyWithImpl<
          _$UpdateMapPositionEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getCurrentLocation,
    required TResult Function(mp.Position position) updateMapPosition,
    required TResult Function(double latitude, double longitude) geocodeAddress,
    required TResult Function() requestPermission,
    required TResult Function() checkServiceStatus,
  }) {
    return updateMapPosition(position);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getCurrentLocation,
    TResult? Function(mp.Position position)? updateMapPosition,
    TResult? Function(double latitude, double longitude)? geocodeAddress,
    TResult? Function()? requestPermission,
    TResult? Function()? checkServiceStatus,
  }) {
    return updateMapPosition?.call(position);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getCurrentLocation,
    TResult Function(mp.Position position)? updateMapPosition,
    TResult Function(double latitude, double longitude)? geocodeAddress,
    TResult Function()? requestPermission,
    TResult Function()? checkServiceStatus,
    required TResult orElse(),
  }) {
    if (updateMapPosition != null) {
      return updateMapPosition(position);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetCurrentLocationEvent value) getCurrentLocation,
    required TResult Function(UpdateMapPositionEvent value) updateMapPosition,
    required TResult Function(GeocodeAddressEvent value) geocodeAddress,
    required TResult Function(RequestPermissionEvent value) requestPermission,
    required TResult Function(CheckServiceStatusEvent value) checkServiceStatus,
  }) {
    return updateMapPosition(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetCurrentLocationEvent value)? getCurrentLocation,
    TResult? Function(UpdateMapPositionEvent value)? updateMapPosition,
    TResult? Function(GeocodeAddressEvent value)? geocodeAddress,
    TResult? Function(RequestPermissionEvent value)? requestPermission,
    TResult? Function(CheckServiceStatusEvent value)? checkServiceStatus,
  }) {
    return updateMapPosition?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetCurrentLocationEvent value)? getCurrentLocation,
    TResult Function(UpdateMapPositionEvent value)? updateMapPosition,
    TResult Function(GeocodeAddressEvent value)? geocodeAddress,
    TResult Function(RequestPermissionEvent value)? requestPermission,
    TResult Function(CheckServiceStatusEvent value)? checkServiceStatus,
    required TResult orElse(),
  }) {
    if (updateMapPosition != null) {
      return updateMapPosition(this);
    }
    return orElse();
  }
}

abstract class UpdateMapPositionEvent implements LocationEvent {
  const factory UpdateMapPositionEvent({required final mp.Position position}) =
      _$UpdateMapPositionEventImpl;

  mp.Position get position;
  @JsonKey(ignore: true)
  _$$UpdateMapPositionEventImplCopyWith<_$UpdateMapPositionEventImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GeocodeAddressEventImplCopyWith<$Res> {
  factory _$$GeocodeAddressEventImplCopyWith(_$GeocodeAddressEventImpl value,
          $Res Function(_$GeocodeAddressEventImpl) then) =
      __$$GeocodeAddressEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double latitude, double longitude});
}

/// @nodoc
class __$$GeocodeAddressEventImplCopyWithImpl<$Res>
    extends _$LocationEventCopyWithImpl<$Res, _$GeocodeAddressEventImpl>
    implements _$$GeocodeAddressEventImplCopyWith<$Res> {
  __$$GeocodeAddressEventImplCopyWithImpl(_$GeocodeAddressEventImpl _value,
      $Res Function(_$GeocodeAddressEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
  }) {
    return _then(_$GeocodeAddressEventImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$GeocodeAddressEventImpl implements GeocodeAddressEvent {
  const _$GeocodeAddressEventImpl(
      {required this.latitude, required this.longitude});

  @override
  final double latitude;
  @override
  final double longitude;

  @override
  String toString() {
    return 'LocationEvent.geocodeAddress(latitude: $latitude, longitude: $longitude)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GeocodeAddressEventImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GeocodeAddressEventImplCopyWith<_$GeocodeAddressEventImpl> get copyWith =>
      __$$GeocodeAddressEventImplCopyWithImpl<_$GeocodeAddressEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getCurrentLocation,
    required TResult Function(mp.Position position) updateMapPosition,
    required TResult Function(double latitude, double longitude) geocodeAddress,
    required TResult Function() requestPermission,
    required TResult Function() checkServiceStatus,
  }) {
    return geocodeAddress(latitude, longitude);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getCurrentLocation,
    TResult? Function(mp.Position position)? updateMapPosition,
    TResult? Function(double latitude, double longitude)? geocodeAddress,
    TResult? Function()? requestPermission,
    TResult? Function()? checkServiceStatus,
  }) {
    return geocodeAddress?.call(latitude, longitude);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getCurrentLocation,
    TResult Function(mp.Position position)? updateMapPosition,
    TResult Function(double latitude, double longitude)? geocodeAddress,
    TResult Function()? requestPermission,
    TResult Function()? checkServiceStatus,
    required TResult orElse(),
  }) {
    if (geocodeAddress != null) {
      return geocodeAddress(latitude, longitude);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetCurrentLocationEvent value) getCurrentLocation,
    required TResult Function(UpdateMapPositionEvent value) updateMapPosition,
    required TResult Function(GeocodeAddressEvent value) geocodeAddress,
    required TResult Function(RequestPermissionEvent value) requestPermission,
    required TResult Function(CheckServiceStatusEvent value) checkServiceStatus,
  }) {
    return geocodeAddress(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetCurrentLocationEvent value)? getCurrentLocation,
    TResult? Function(UpdateMapPositionEvent value)? updateMapPosition,
    TResult? Function(GeocodeAddressEvent value)? geocodeAddress,
    TResult? Function(RequestPermissionEvent value)? requestPermission,
    TResult? Function(CheckServiceStatusEvent value)? checkServiceStatus,
  }) {
    return geocodeAddress?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetCurrentLocationEvent value)? getCurrentLocation,
    TResult Function(UpdateMapPositionEvent value)? updateMapPosition,
    TResult Function(GeocodeAddressEvent value)? geocodeAddress,
    TResult Function(RequestPermissionEvent value)? requestPermission,
    TResult Function(CheckServiceStatusEvent value)? checkServiceStatus,
    required TResult orElse(),
  }) {
    if (geocodeAddress != null) {
      return geocodeAddress(this);
    }
    return orElse();
  }
}

abstract class GeocodeAddressEvent implements LocationEvent {
  const factory GeocodeAddressEvent(
      {required final double latitude,
      required final double longitude}) = _$GeocodeAddressEventImpl;

  double get latitude;
  double get longitude;
  @JsonKey(ignore: true)
  _$$GeocodeAddressEventImplCopyWith<_$GeocodeAddressEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RequestPermissionEventImplCopyWith<$Res> {
  factory _$$RequestPermissionEventImplCopyWith(
          _$RequestPermissionEventImpl value,
          $Res Function(_$RequestPermissionEventImpl) then) =
      __$$RequestPermissionEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RequestPermissionEventImplCopyWithImpl<$Res>
    extends _$LocationEventCopyWithImpl<$Res, _$RequestPermissionEventImpl>
    implements _$$RequestPermissionEventImplCopyWith<$Res> {
  __$$RequestPermissionEventImplCopyWithImpl(
      _$RequestPermissionEventImpl _value,
      $Res Function(_$RequestPermissionEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$RequestPermissionEventImpl implements RequestPermissionEvent {
  const _$RequestPermissionEventImpl();

  @override
  String toString() {
    return 'LocationEvent.requestPermission()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RequestPermissionEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getCurrentLocation,
    required TResult Function(mp.Position position) updateMapPosition,
    required TResult Function(double latitude, double longitude) geocodeAddress,
    required TResult Function() requestPermission,
    required TResult Function() checkServiceStatus,
  }) {
    return requestPermission();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getCurrentLocation,
    TResult? Function(mp.Position position)? updateMapPosition,
    TResult? Function(double latitude, double longitude)? geocodeAddress,
    TResult? Function()? requestPermission,
    TResult? Function()? checkServiceStatus,
  }) {
    return requestPermission?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getCurrentLocation,
    TResult Function(mp.Position position)? updateMapPosition,
    TResult Function(double latitude, double longitude)? geocodeAddress,
    TResult Function()? requestPermission,
    TResult Function()? checkServiceStatus,
    required TResult orElse(),
  }) {
    if (requestPermission != null) {
      return requestPermission();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetCurrentLocationEvent value) getCurrentLocation,
    required TResult Function(UpdateMapPositionEvent value) updateMapPosition,
    required TResult Function(GeocodeAddressEvent value) geocodeAddress,
    required TResult Function(RequestPermissionEvent value) requestPermission,
    required TResult Function(CheckServiceStatusEvent value) checkServiceStatus,
  }) {
    return requestPermission(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetCurrentLocationEvent value)? getCurrentLocation,
    TResult? Function(UpdateMapPositionEvent value)? updateMapPosition,
    TResult? Function(GeocodeAddressEvent value)? geocodeAddress,
    TResult? Function(RequestPermissionEvent value)? requestPermission,
    TResult? Function(CheckServiceStatusEvent value)? checkServiceStatus,
  }) {
    return requestPermission?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetCurrentLocationEvent value)? getCurrentLocation,
    TResult Function(UpdateMapPositionEvent value)? updateMapPosition,
    TResult Function(GeocodeAddressEvent value)? geocodeAddress,
    TResult Function(RequestPermissionEvent value)? requestPermission,
    TResult Function(CheckServiceStatusEvent value)? checkServiceStatus,
    required TResult orElse(),
  }) {
    if (requestPermission != null) {
      return requestPermission(this);
    }
    return orElse();
  }
}

abstract class RequestPermissionEvent implements LocationEvent {
  const factory RequestPermissionEvent() = _$RequestPermissionEventImpl;
}

/// @nodoc
abstract class _$$CheckServiceStatusEventImplCopyWith<$Res> {
  factory _$$CheckServiceStatusEventImplCopyWith(
          _$CheckServiceStatusEventImpl value,
          $Res Function(_$CheckServiceStatusEventImpl) then) =
      __$$CheckServiceStatusEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$CheckServiceStatusEventImplCopyWithImpl<$Res>
    extends _$LocationEventCopyWithImpl<$Res, _$CheckServiceStatusEventImpl>
    implements _$$CheckServiceStatusEventImplCopyWith<$Res> {
  __$$CheckServiceStatusEventImplCopyWithImpl(
      _$CheckServiceStatusEventImpl _value,
      $Res Function(_$CheckServiceStatusEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$CheckServiceStatusEventImpl implements CheckServiceStatusEvent {
  const _$CheckServiceStatusEventImpl();

  @override
  String toString() {
    return 'LocationEvent.checkServiceStatus()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckServiceStatusEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getCurrentLocation,
    required TResult Function(mp.Position position) updateMapPosition,
    required TResult Function(double latitude, double longitude) geocodeAddress,
    required TResult Function() requestPermission,
    required TResult Function() checkServiceStatus,
  }) {
    return checkServiceStatus();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getCurrentLocation,
    TResult? Function(mp.Position position)? updateMapPosition,
    TResult? Function(double latitude, double longitude)? geocodeAddress,
    TResult? Function()? requestPermission,
    TResult? Function()? checkServiceStatus,
  }) {
    return checkServiceStatus?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getCurrentLocation,
    TResult Function(mp.Position position)? updateMapPosition,
    TResult Function(double latitude, double longitude)? geocodeAddress,
    TResult Function()? requestPermission,
    TResult Function()? checkServiceStatus,
    required TResult orElse(),
  }) {
    if (checkServiceStatus != null) {
      return checkServiceStatus();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetCurrentLocationEvent value) getCurrentLocation,
    required TResult Function(UpdateMapPositionEvent value) updateMapPosition,
    required TResult Function(GeocodeAddressEvent value) geocodeAddress,
    required TResult Function(RequestPermissionEvent value) requestPermission,
    required TResult Function(CheckServiceStatusEvent value) checkServiceStatus,
  }) {
    return checkServiceStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetCurrentLocationEvent value)? getCurrentLocation,
    TResult? Function(UpdateMapPositionEvent value)? updateMapPosition,
    TResult? Function(GeocodeAddressEvent value)? geocodeAddress,
    TResult? Function(RequestPermissionEvent value)? requestPermission,
    TResult? Function(CheckServiceStatusEvent value)? checkServiceStatus,
  }) {
    return checkServiceStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetCurrentLocationEvent value)? getCurrentLocation,
    TResult Function(UpdateMapPositionEvent value)? updateMapPosition,
    TResult Function(GeocodeAddressEvent value)? geocodeAddress,
    TResult Function(RequestPermissionEvent value)? requestPermission,
    TResult Function(CheckServiceStatusEvent value)? checkServiceStatus,
    required TResult orElse(),
  }) {
    if (checkServiceStatus != null) {
      return checkServiceStatus(this);
    }
    return orElse();
  }
}

abstract class CheckServiceStatusEvent implements LocationEvent {
  const factory CheckServiceStatusEvent() = _$CheckServiceStatusEventImpl;
}
