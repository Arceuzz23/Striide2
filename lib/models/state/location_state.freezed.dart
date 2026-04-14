// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LocationState {

@JsonKey(includeFromJson: false, includeToJson: false) gl.Position? get currentPosition;@JsonKey(includeFromJson: false, includeToJson: false) mp.Position? get mapPosition; String? get currentAddress; bool get isLoading; bool get hasPermission; bool get isLocationServiceEnabled; String? get error; DateTime? get lastUpdated;
/// Create a copy of LocationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationStateCopyWith<LocationState> get copyWith => _$LocationStateCopyWithImpl<LocationState>(this as LocationState, _$identity);

  /// Serializes this LocationState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationState&&(identical(other.currentPosition, currentPosition) || other.currentPosition == currentPosition)&&const DeepCollectionEquality().equals(other.mapPosition, mapPosition)&&(identical(other.currentAddress, currentAddress) || other.currentAddress == currentAddress)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.hasPermission, hasPermission) || other.hasPermission == hasPermission)&&(identical(other.isLocationServiceEnabled, isLocationServiceEnabled) || other.isLocationServiceEnabled == isLocationServiceEnabled)&&(identical(other.error, error) || other.error == error)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentPosition,const DeepCollectionEquality().hash(mapPosition),currentAddress,isLoading,hasPermission,isLocationServiceEnabled,error,lastUpdated);

@override
String toString() {
  return 'LocationState(currentPosition: $currentPosition, mapPosition: $mapPosition, currentAddress: $currentAddress, isLoading: $isLoading, hasPermission: $hasPermission, isLocationServiceEnabled: $isLocationServiceEnabled, error: $error, lastUpdated: $lastUpdated)';
}


}

/// @nodoc
abstract mixin class $LocationStateCopyWith<$Res>  {
  factory $LocationStateCopyWith(LocationState value, $Res Function(LocationState) _then) = _$LocationStateCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) gl.Position? currentPosition,@JsonKey(includeFromJson: false, includeToJson: false) mp.Position? mapPosition, String? currentAddress, bool isLoading, bool hasPermission, bool isLocationServiceEnabled, String? error, DateTime? lastUpdated
});




}
/// @nodoc
class _$LocationStateCopyWithImpl<$Res>
    implements $LocationStateCopyWith<$Res> {
  _$LocationStateCopyWithImpl(this._self, this._then);

  final LocationState _self;
  final $Res Function(LocationState) _then;

/// Create a copy of LocationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPosition = freezed,Object? mapPosition = freezed,Object? currentAddress = freezed,Object? isLoading = null,Object? hasPermission = null,Object? isLocationServiceEnabled = null,Object? error = freezed,Object? lastUpdated = freezed,}) {
  return _then(_self.copyWith(
currentPosition: freezed == currentPosition ? _self.currentPosition : currentPosition // ignore: cast_nullable_to_non_nullable
as gl.Position?,mapPosition: freezed == mapPosition ? _self.mapPosition : mapPosition // ignore: cast_nullable_to_non_nullable
as mp.Position?,currentAddress: freezed == currentAddress ? _self.currentAddress : currentAddress // ignore: cast_nullable_to_non_nullable
as String?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,hasPermission: null == hasPermission ? _self.hasPermission : hasPermission // ignore: cast_nullable_to_non_nullable
as bool,isLocationServiceEnabled: null == isLocationServiceEnabled ? _self.isLocationServiceEnabled : isLocationServiceEnabled // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationState].
extension LocationStatePatterns on LocationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationState value)  $default,){
final _that = this;
switch (_that) {
case _LocationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationState value)?  $default,){
final _that = this;
switch (_that) {
case _LocationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  gl.Position? currentPosition, @JsonKey(includeFromJson: false, includeToJson: false)  mp.Position? mapPosition,  String? currentAddress,  bool isLoading,  bool hasPermission,  bool isLocationServiceEnabled,  String? error,  DateTime? lastUpdated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationState() when $default != null:
return $default(_that.currentPosition,_that.mapPosition,_that.currentAddress,_that.isLoading,_that.hasPermission,_that.isLocationServiceEnabled,_that.error,_that.lastUpdated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  gl.Position? currentPosition, @JsonKey(includeFromJson: false, includeToJson: false)  mp.Position? mapPosition,  String? currentAddress,  bool isLoading,  bool hasPermission,  bool isLocationServiceEnabled,  String? error,  DateTime? lastUpdated)  $default,) {final _that = this;
switch (_that) {
case _LocationState():
return $default(_that.currentPosition,_that.mapPosition,_that.currentAddress,_that.isLoading,_that.hasPermission,_that.isLocationServiceEnabled,_that.error,_that.lastUpdated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeFromJson: false, includeToJson: false)  gl.Position? currentPosition, @JsonKey(includeFromJson: false, includeToJson: false)  mp.Position? mapPosition,  String? currentAddress,  bool isLoading,  bool hasPermission,  bool isLocationServiceEnabled,  String? error,  DateTime? lastUpdated)?  $default,) {final _that = this;
switch (_that) {
case _LocationState() when $default != null:
return $default(_that.currentPosition,_that.mapPosition,_that.currentAddress,_that.isLoading,_that.hasPermission,_that.isLocationServiceEnabled,_that.error,_that.lastUpdated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationState implements LocationState {
  const _LocationState({@JsonKey(includeFromJson: false, includeToJson: false) this.currentPosition = null, @JsonKey(includeFromJson: false, includeToJson: false) this.mapPosition = null, this.currentAddress = null, this.isLoading = false, this.hasPermission = false, this.isLocationServiceEnabled = false, this.error = null, this.lastUpdated = null});
  factory _LocationState.fromJson(Map<String, dynamic> json) => _$LocationStateFromJson(json);

@override@JsonKey(includeFromJson: false, includeToJson: false) final  gl.Position? currentPosition;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  mp.Position? mapPosition;
@override@JsonKey() final  String? currentAddress;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool hasPermission;
@override@JsonKey() final  bool isLocationServiceEnabled;
@override@JsonKey() final  String? error;
@override@JsonKey() final  DateTime? lastUpdated;

/// Create a copy of LocationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationStateCopyWith<_LocationState> get copyWith => __$LocationStateCopyWithImpl<_LocationState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationState&&(identical(other.currentPosition, currentPosition) || other.currentPosition == currentPosition)&&const DeepCollectionEquality().equals(other.mapPosition, mapPosition)&&(identical(other.currentAddress, currentAddress) || other.currentAddress == currentAddress)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.hasPermission, hasPermission) || other.hasPermission == hasPermission)&&(identical(other.isLocationServiceEnabled, isLocationServiceEnabled) || other.isLocationServiceEnabled == isLocationServiceEnabled)&&(identical(other.error, error) || other.error == error)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentPosition,const DeepCollectionEquality().hash(mapPosition),currentAddress,isLoading,hasPermission,isLocationServiceEnabled,error,lastUpdated);

@override
String toString() {
  return 'LocationState(currentPosition: $currentPosition, mapPosition: $mapPosition, currentAddress: $currentAddress, isLoading: $isLoading, hasPermission: $hasPermission, isLocationServiceEnabled: $isLocationServiceEnabled, error: $error, lastUpdated: $lastUpdated)';
}


}

/// @nodoc
abstract mixin class _$LocationStateCopyWith<$Res> implements $LocationStateCopyWith<$Res> {
  factory _$LocationStateCopyWith(_LocationState value, $Res Function(_LocationState) _then) = __$LocationStateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) gl.Position? currentPosition,@JsonKey(includeFromJson: false, includeToJson: false) mp.Position? mapPosition, String? currentAddress, bool isLoading, bool hasPermission, bool isLocationServiceEnabled, String? error, DateTime? lastUpdated
});




}
/// @nodoc
class __$LocationStateCopyWithImpl<$Res>
    implements _$LocationStateCopyWith<$Res> {
  __$LocationStateCopyWithImpl(this._self, this._then);

  final _LocationState _self;
  final $Res Function(_LocationState) _then;

/// Create a copy of LocationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPosition = freezed,Object? mapPosition = freezed,Object? currentAddress = freezed,Object? isLoading = null,Object? hasPermission = null,Object? isLocationServiceEnabled = null,Object? error = freezed,Object? lastUpdated = freezed,}) {
  return _then(_LocationState(
currentPosition: freezed == currentPosition ? _self.currentPosition : currentPosition // ignore: cast_nullable_to_non_nullable
as gl.Position?,mapPosition: freezed == mapPosition ? _self.mapPosition : mapPosition // ignore: cast_nullable_to_non_nullable
as mp.Position?,currentAddress: freezed == currentAddress ? _self.currentAddress : currentAddress // ignore: cast_nullable_to_non_nullable
as String?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,hasPermission: null == hasPermission ? _self.hasPermission : hasPermission // ignore: cast_nullable_to_non_nullable
as bool,isLocationServiceEnabled: null == isLocationServiceEnabled ? _self.isLocationServiceEnabled : isLocationServiceEnabled // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$LocationEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocationEvent()';
}


}

/// @nodoc
class $LocationEventCopyWith<$Res>  {
$LocationEventCopyWith(LocationEvent _, $Res Function(LocationEvent) __);
}


/// Adds pattern-matching-related methods to [LocationEvent].
extension LocationEventPatterns on LocationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetCurrentLocationEvent value)?  getCurrentLocation,TResult Function( UpdateMapPositionEvent value)?  updateMapPosition,TResult Function( GeocodeAddressEvent value)?  geocodeAddress,TResult Function( RequestPermissionEvent value)?  requestPermission,TResult Function( CheckServiceStatusEvent value)?  checkServiceStatus,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetCurrentLocationEvent() when getCurrentLocation != null:
return getCurrentLocation(_that);case UpdateMapPositionEvent() when updateMapPosition != null:
return updateMapPosition(_that);case GeocodeAddressEvent() when geocodeAddress != null:
return geocodeAddress(_that);case RequestPermissionEvent() when requestPermission != null:
return requestPermission(_that);case CheckServiceStatusEvent() when checkServiceStatus != null:
return checkServiceStatus(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetCurrentLocationEvent value)  getCurrentLocation,required TResult Function( UpdateMapPositionEvent value)  updateMapPosition,required TResult Function( GeocodeAddressEvent value)  geocodeAddress,required TResult Function( RequestPermissionEvent value)  requestPermission,required TResult Function( CheckServiceStatusEvent value)  checkServiceStatus,}){
final _that = this;
switch (_that) {
case GetCurrentLocationEvent():
return getCurrentLocation(_that);case UpdateMapPositionEvent():
return updateMapPosition(_that);case GeocodeAddressEvent():
return geocodeAddress(_that);case RequestPermissionEvent():
return requestPermission(_that);case CheckServiceStatusEvent():
return checkServiceStatus(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetCurrentLocationEvent value)?  getCurrentLocation,TResult? Function( UpdateMapPositionEvent value)?  updateMapPosition,TResult? Function( GeocodeAddressEvent value)?  geocodeAddress,TResult? Function( RequestPermissionEvent value)?  requestPermission,TResult? Function( CheckServiceStatusEvent value)?  checkServiceStatus,}){
final _that = this;
switch (_that) {
case GetCurrentLocationEvent() when getCurrentLocation != null:
return getCurrentLocation(_that);case UpdateMapPositionEvent() when updateMapPosition != null:
return updateMapPosition(_that);case GeocodeAddressEvent() when geocodeAddress != null:
return geocodeAddress(_that);case RequestPermissionEvent() when requestPermission != null:
return requestPermission(_that);case CheckServiceStatusEvent() when checkServiceStatus != null:
return checkServiceStatus(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getCurrentLocation,TResult Function( mp.Position position)?  updateMapPosition,TResult Function( double latitude,  double longitude)?  geocodeAddress,TResult Function()?  requestPermission,TResult Function()?  checkServiceStatus,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetCurrentLocationEvent() when getCurrentLocation != null:
return getCurrentLocation();case UpdateMapPositionEvent() when updateMapPosition != null:
return updateMapPosition(_that.position);case GeocodeAddressEvent() when geocodeAddress != null:
return geocodeAddress(_that.latitude,_that.longitude);case RequestPermissionEvent() when requestPermission != null:
return requestPermission();case CheckServiceStatusEvent() when checkServiceStatus != null:
return checkServiceStatus();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getCurrentLocation,required TResult Function( mp.Position position)  updateMapPosition,required TResult Function( double latitude,  double longitude)  geocodeAddress,required TResult Function()  requestPermission,required TResult Function()  checkServiceStatus,}) {final _that = this;
switch (_that) {
case GetCurrentLocationEvent():
return getCurrentLocation();case UpdateMapPositionEvent():
return updateMapPosition(_that.position);case GeocodeAddressEvent():
return geocodeAddress(_that.latitude,_that.longitude);case RequestPermissionEvent():
return requestPermission();case CheckServiceStatusEvent():
return checkServiceStatus();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getCurrentLocation,TResult? Function( mp.Position position)?  updateMapPosition,TResult? Function( double latitude,  double longitude)?  geocodeAddress,TResult? Function()?  requestPermission,TResult? Function()?  checkServiceStatus,}) {final _that = this;
switch (_that) {
case GetCurrentLocationEvent() when getCurrentLocation != null:
return getCurrentLocation();case UpdateMapPositionEvent() when updateMapPosition != null:
return updateMapPosition(_that.position);case GeocodeAddressEvent() when geocodeAddress != null:
return geocodeAddress(_that.latitude,_that.longitude);case RequestPermissionEvent() when requestPermission != null:
return requestPermission();case CheckServiceStatusEvent() when checkServiceStatus != null:
return checkServiceStatus();case _:
  return null;

}
}

}

/// @nodoc


class GetCurrentLocationEvent implements LocationEvent {
  const GetCurrentLocationEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetCurrentLocationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocationEvent.getCurrentLocation()';
}


}




/// @nodoc


class UpdateMapPositionEvent implements LocationEvent {
  const UpdateMapPositionEvent({required this.position});
  

 final  mp.Position position;

/// Create a copy of LocationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateMapPositionEventCopyWith<UpdateMapPositionEvent> get copyWith => _$UpdateMapPositionEventCopyWithImpl<UpdateMapPositionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateMapPositionEvent&&const DeepCollectionEquality().equals(other.position, position));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(position));

@override
String toString() {
  return 'LocationEvent.updateMapPosition(position: $position)';
}


}

/// @nodoc
abstract mixin class $UpdateMapPositionEventCopyWith<$Res> implements $LocationEventCopyWith<$Res> {
  factory $UpdateMapPositionEventCopyWith(UpdateMapPositionEvent value, $Res Function(UpdateMapPositionEvent) _then) = _$UpdateMapPositionEventCopyWithImpl;
@useResult
$Res call({
 mp.Position position
});




}
/// @nodoc
class _$UpdateMapPositionEventCopyWithImpl<$Res>
    implements $UpdateMapPositionEventCopyWith<$Res> {
  _$UpdateMapPositionEventCopyWithImpl(this._self, this._then);

  final UpdateMapPositionEvent _self;
  final $Res Function(UpdateMapPositionEvent) _then;

/// Create a copy of LocationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? position = null,}) {
  return _then(UpdateMapPositionEvent(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as mp.Position,
  ));
}


}

/// @nodoc


class GeocodeAddressEvent implements LocationEvent {
  const GeocodeAddressEvent({required this.latitude, required this.longitude});
  

 final  double latitude;
 final  double longitude;

/// Create a copy of LocationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GeocodeAddressEventCopyWith<GeocodeAddressEvent> get copyWith => _$GeocodeAddressEventCopyWithImpl<GeocodeAddressEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeocodeAddressEvent&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}


@override
int get hashCode => Object.hash(runtimeType,latitude,longitude);

@override
String toString() {
  return 'LocationEvent.geocodeAddress(latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class $GeocodeAddressEventCopyWith<$Res> implements $LocationEventCopyWith<$Res> {
  factory $GeocodeAddressEventCopyWith(GeocodeAddressEvent value, $Res Function(GeocodeAddressEvent) _then) = _$GeocodeAddressEventCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude
});




}
/// @nodoc
class _$GeocodeAddressEventCopyWithImpl<$Res>
    implements $GeocodeAddressEventCopyWith<$Res> {
  _$GeocodeAddressEventCopyWithImpl(this._self, this._then);

  final GeocodeAddressEvent _self;
  final $Res Function(GeocodeAddressEvent) _then;

/// Create a copy of LocationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,}) {
  return _then(GeocodeAddressEvent(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class RequestPermissionEvent implements LocationEvent {
  const RequestPermissionEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestPermissionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocationEvent.requestPermission()';
}


}




/// @nodoc


class CheckServiceStatusEvent implements LocationEvent {
  const CheckServiceStatusEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckServiceStatusEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocationEvent.checkServiceStatus()';
}


}




// dart format on
