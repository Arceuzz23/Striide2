// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reports_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReportsState {

 List<Map<String, dynamic>> get reports; bool get isLoading; bool get isRefreshing; String? get error; DateTime? get lastUpdated; Map<String, dynamic> get filters;
/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportsStateCopyWith<ReportsState> get copyWith => _$ReportsStateCopyWithImpl<ReportsState>(this as ReportsState, _$identity);

  /// Serializes this ReportsState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportsState&&const DeepCollectionEquality().equals(other.reports, reports)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.error, error) || other.error == error)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated)&&const DeepCollectionEquality().equals(other.filters, filters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(reports),isLoading,isRefreshing,error,lastUpdated,const DeepCollectionEquality().hash(filters));

@override
String toString() {
  return 'ReportsState(reports: $reports, isLoading: $isLoading, isRefreshing: $isRefreshing, error: $error, lastUpdated: $lastUpdated, filters: $filters)';
}


}

/// @nodoc
abstract mixin class $ReportsStateCopyWith<$Res>  {
  factory $ReportsStateCopyWith(ReportsState value, $Res Function(ReportsState) _then) = _$ReportsStateCopyWithImpl;
@useResult
$Res call({
 List<Map<String, dynamic>> reports, bool isLoading, bool isRefreshing, String? error, DateTime? lastUpdated, Map<String, dynamic> filters
});




}
/// @nodoc
class _$ReportsStateCopyWithImpl<$Res>
    implements $ReportsStateCopyWith<$Res> {
  _$ReportsStateCopyWithImpl(this._self, this._then);

  final ReportsState _self;
  final $Res Function(ReportsState) _then;

/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reports = null,Object? isLoading = null,Object? isRefreshing = null,Object? error = freezed,Object? lastUpdated = freezed,Object? filters = null,}) {
  return _then(_self.copyWith(
reports: null == reports ? _self.reports : reports // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportsState].
extension ReportsStatePatterns on ReportsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportsState value)  $default,){
final _that = this;
switch (_that) {
case _ReportsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportsState value)?  $default,){
final _that = this;
switch (_that) {
case _ReportsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Map<String, dynamic>> reports,  bool isLoading,  bool isRefreshing,  String? error,  DateTime? lastUpdated,  Map<String, dynamic> filters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportsState() when $default != null:
return $default(_that.reports,_that.isLoading,_that.isRefreshing,_that.error,_that.lastUpdated,_that.filters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Map<String, dynamic>> reports,  bool isLoading,  bool isRefreshing,  String? error,  DateTime? lastUpdated,  Map<String, dynamic> filters)  $default,) {final _that = this;
switch (_that) {
case _ReportsState():
return $default(_that.reports,_that.isLoading,_that.isRefreshing,_that.error,_that.lastUpdated,_that.filters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Map<String, dynamic>> reports,  bool isLoading,  bool isRefreshing,  String? error,  DateTime? lastUpdated,  Map<String, dynamic> filters)?  $default,) {final _that = this;
switch (_that) {
case _ReportsState() when $default != null:
return $default(_that.reports,_that.isLoading,_that.isRefreshing,_that.error,_that.lastUpdated,_that.filters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportsState implements ReportsState {
  const _ReportsState({final  List<Map<String, dynamic>> reports = const [], this.isLoading = false, this.isRefreshing = false, this.error = null, this.lastUpdated = null, final  Map<String, dynamic> filters = const {}}): _reports = reports,_filters = filters;
  factory _ReportsState.fromJson(Map<String, dynamic> json) => _$ReportsStateFromJson(json);

 final  List<Map<String, dynamic>> _reports;
@override@JsonKey() List<Map<String, dynamic>> get reports {
  if (_reports is EqualUnmodifiableListView) return _reports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reports);
}

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isRefreshing;
@override@JsonKey() final  String? error;
@override@JsonKey() final  DateTime? lastUpdated;
 final  Map<String, dynamic> _filters;
@override@JsonKey() Map<String, dynamic> get filters {
  if (_filters is EqualUnmodifiableMapView) return _filters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_filters);
}


/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportsStateCopyWith<_ReportsState> get copyWith => __$ReportsStateCopyWithImpl<_ReportsState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportsStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportsState&&const DeepCollectionEquality().equals(other._reports, _reports)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.error, error) || other.error == error)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated)&&const DeepCollectionEquality().equals(other._filters, _filters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_reports),isLoading,isRefreshing,error,lastUpdated,const DeepCollectionEquality().hash(_filters));

@override
String toString() {
  return 'ReportsState(reports: $reports, isLoading: $isLoading, isRefreshing: $isRefreshing, error: $error, lastUpdated: $lastUpdated, filters: $filters)';
}


}

/// @nodoc
abstract mixin class _$ReportsStateCopyWith<$Res> implements $ReportsStateCopyWith<$Res> {
  factory _$ReportsStateCopyWith(_ReportsState value, $Res Function(_ReportsState) _then) = __$ReportsStateCopyWithImpl;
@override @useResult
$Res call({
 List<Map<String, dynamic>> reports, bool isLoading, bool isRefreshing, String? error, DateTime? lastUpdated, Map<String, dynamic> filters
});




}
/// @nodoc
class __$ReportsStateCopyWithImpl<$Res>
    implements _$ReportsStateCopyWith<$Res> {
  __$ReportsStateCopyWithImpl(this._self, this._then);

  final _ReportsState _self;
  final $Res Function(_ReportsState) _then;

/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reports = null,Object? isLoading = null,Object? isRefreshing = null,Object? error = freezed,Object? lastUpdated = freezed,Object? filters = null,}) {
  return _then(_ReportsState(
reports: null == reports ? _self._reports : reports // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,filters: null == filters ? _self._filters : filters // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc
mixin _$ReportsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReportsEvent()';
}


}

/// @nodoc
class $ReportsEventCopyWith<$Res>  {
$ReportsEventCopyWith(ReportsEvent _, $Res Function(ReportsEvent) __);
}


/// Adds pattern-matching-related methods to [ReportsEvent].
extension ReportsEventPatterns on ReportsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadReportsEvent value)?  load,TResult Function( RefreshReportsEvent value)?  refresh,TResult Function( CreateReportEvent value)?  create,TResult Function( UpdateReportEvent value)?  update,TResult Function( DeleteReportEvent value)?  delete,TResult Function( VoteReportEvent value)?  vote,TResult Function( FilterReportsEvent value)?  filter,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadReportsEvent() when load != null:
return load(_that);case RefreshReportsEvent() when refresh != null:
return refresh(_that);case CreateReportEvent() when create != null:
return create(_that);case UpdateReportEvent() when update != null:
return update(_that);case DeleteReportEvent() when delete != null:
return delete(_that);case VoteReportEvent() when vote != null:
return vote(_that);case FilterReportsEvent() when filter != null:
return filter(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadReportsEvent value)  load,required TResult Function( RefreshReportsEvent value)  refresh,required TResult Function( CreateReportEvent value)  create,required TResult Function( UpdateReportEvent value)  update,required TResult Function( DeleteReportEvent value)  delete,required TResult Function( VoteReportEvent value)  vote,required TResult Function( FilterReportsEvent value)  filter,}){
final _that = this;
switch (_that) {
case LoadReportsEvent():
return load(_that);case RefreshReportsEvent():
return refresh(_that);case CreateReportEvent():
return create(_that);case UpdateReportEvent():
return update(_that);case DeleteReportEvent():
return delete(_that);case VoteReportEvent():
return vote(_that);case FilterReportsEvent():
return filter(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadReportsEvent value)?  load,TResult? Function( RefreshReportsEvent value)?  refresh,TResult? Function( CreateReportEvent value)?  create,TResult? Function( UpdateReportEvent value)?  update,TResult? Function( DeleteReportEvent value)?  delete,TResult? Function( VoteReportEvent value)?  vote,TResult? Function( FilterReportsEvent value)?  filter,}){
final _that = this;
switch (_that) {
case LoadReportsEvent() when load != null:
return load(_that);case RefreshReportsEvent() when refresh != null:
return refresh(_that);case CreateReportEvent() when create != null:
return create(_that);case UpdateReportEvent() when update != null:
return update(_that);case DeleteReportEvent() when delete != null:
return delete(_that);case VoteReportEvent() when vote != null:
return vote(_that);case FilterReportsEvent() when filter != null:
return filter(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function()?  refresh,TResult Function( String description,  mp.Position position,  String address,  List<String> mediaUrls)?  create,TResult Function( String reportId,  Map<String, dynamic> data)?  update,TResult Function( String reportId)?  delete,TResult Function( String reportId,  String voteType)?  vote,TResult Function( Map<String, dynamic> filters)?  filter,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadReportsEvent() when load != null:
return load();case RefreshReportsEvent() when refresh != null:
return refresh();case CreateReportEvent() when create != null:
return create(_that.description,_that.position,_that.address,_that.mediaUrls);case UpdateReportEvent() when update != null:
return update(_that.reportId,_that.data);case DeleteReportEvent() when delete != null:
return delete(_that.reportId);case VoteReportEvent() when vote != null:
return vote(_that.reportId,_that.voteType);case FilterReportsEvent() when filter != null:
return filter(_that.filters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function()  refresh,required TResult Function( String description,  mp.Position position,  String address,  List<String> mediaUrls)  create,required TResult Function( String reportId,  Map<String, dynamic> data)  update,required TResult Function( String reportId)  delete,required TResult Function( String reportId,  String voteType)  vote,required TResult Function( Map<String, dynamic> filters)  filter,}) {final _that = this;
switch (_that) {
case LoadReportsEvent():
return load();case RefreshReportsEvent():
return refresh();case CreateReportEvent():
return create(_that.description,_that.position,_that.address,_that.mediaUrls);case UpdateReportEvent():
return update(_that.reportId,_that.data);case DeleteReportEvent():
return delete(_that.reportId);case VoteReportEvent():
return vote(_that.reportId,_that.voteType);case FilterReportsEvent():
return filter(_that.filters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function()?  refresh,TResult? Function( String description,  mp.Position position,  String address,  List<String> mediaUrls)?  create,TResult? Function( String reportId,  Map<String, dynamic> data)?  update,TResult? Function( String reportId)?  delete,TResult? Function( String reportId,  String voteType)?  vote,TResult? Function( Map<String, dynamic> filters)?  filter,}) {final _that = this;
switch (_that) {
case LoadReportsEvent() when load != null:
return load();case RefreshReportsEvent() when refresh != null:
return refresh();case CreateReportEvent() when create != null:
return create(_that.description,_that.position,_that.address,_that.mediaUrls);case UpdateReportEvent() when update != null:
return update(_that.reportId,_that.data);case DeleteReportEvent() when delete != null:
return delete(_that.reportId);case VoteReportEvent() when vote != null:
return vote(_that.reportId,_that.voteType);case FilterReportsEvent() when filter != null:
return filter(_that.filters);case _:
  return null;

}
}

}

/// @nodoc


class LoadReportsEvent implements ReportsEvent {
  const LoadReportsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadReportsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReportsEvent.load()';
}


}




/// @nodoc


class RefreshReportsEvent implements ReportsEvent {
  const RefreshReportsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshReportsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReportsEvent.refresh()';
}


}




/// @nodoc


class CreateReportEvent implements ReportsEvent {
  const CreateReportEvent({required this.description, required this.position, required this.address, final  List<String> mediaUrls = const []}): _mediaUrls = mediaUrls;
  

 final  String description;
 final  mp.Position position;
 final  String address;
 final  List<String> _mediaUrls;
@JsonKey() List<String> get mediaUrls {
  if (_mediaUrls is EqualUnmodifiableListView) return _mediaUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mediaUrls);
}


/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateReportEventCopyWith<CreateReportEvent> get copyWith => _$CreateReportEventCopyWithImpl<CreateReportEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateReportEvent&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.position, position)&&(identical(other.address, address) || other.address == address)&&const DeepCollectionEquality().equals(other._mediaUrls, _mediaUrls));
}


@override
int get hashCode => Object.hash(runtimeType,description,const DeepCollectionEquality().hash(position),address,const DeepCollectionEquality().hash(_mediaUrls));

@override
String toString() {
  return 'ReportsEvent.create(description: $description, position: $position, address: $address, mediaUrls: $mediaUrls)';
}


}

/// @nodoc
abstract mixin class $CreateReportEventCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory $CreateReportEventCopyWith(CreateReportEvent value, $Res Function(CreateReportEvent) _then) = _$CreateReportEventCopyWithImpl;
@useResult
$Res call({
 String description, mp.Position position, String address, List<String> mediaUrls
});




}
/// @nodoc
class _$CreateReportEventCopyWithImpl<$Res>
    implements $CreateReportEventCopyWith<$Res> {
  _$CreateReportEventCopyWithImpl(this._self, this._then);

  final CreateReportEvent _self;
  final $Res Function(CreateReportEvent) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? description = null,Object? position = null,Object? address = null,Object? mediaUrls = null,}) {
  return _then(CreateReportEvent(
description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as mp.Position,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,mediaUrls: null == mediaUrls ? _self._mediaUrls : mediaUrls // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class UpdateReportEvent implements ReportsEvent {
  const UpdateReportEvent({required this.reportId, required final  Map<String, dynamic> data}): _data = data;
  

 final  String reportId;
 final  Map<String, dynamic> _data;
 Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateReportEventCopyWith<UpdateReportEvent> get copyWith => _$UpdateReportEventCopyWithImpl<UpdateReportEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateReportEvent&&(identical(other.reportId, reportId) || other.reportId == reportId)&&const DeepCollectionEquality().equals(other._data, _data));
}


@override
int get hashCode => Object.hash(runtimeType,reportId,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'ReportsEvent.update(reportId: $reportId, data: $data)';
}


}

/// @nodoc
abstract mixin class $UpdateReportEventCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory $UpdateReportEventCopyWith(UpdateReportEvent value, $Res Function(UpdateReportEvent) _then) = _$UpdateReportEventCopyWithImpl;
@useResult
$Res call({
 String reportId, Map<String, dynamic> data
});




}
/// @nodoc
class _$UpdateReportEventCopyWithImpl<$Res>
    implements $UpdateReportEventCopyWith<$Res> {
  _$UpdateReportEventCopyWithImpl(this._self, this._then);

  final UpdateReportEvent _self;
  final $Res Function(UpdateReportEvent) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reportId = null,Object? data = null,}) {
  return _then(UpdateReportEvent(
reportId: null == reportId ? _self.reportId : reportId // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc


class DeleteReportEvent implements ReportsEvent {
  const DeleteReportEvent({required this.reportId});
  

 final  String reportId;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteReportEventCopyWith<DeleteReportEvent> get copyWith => _$DeleteReportEventCopyWithImpl<DeleteReportEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteReportEvent&&(identical(other.reportId, reportId) || other.reportId == reportId));
}


@override
int get hashCode => Object.hash(runtimeType,reportId);

@override
String toString() {
  return 'ReportsEvent.delete(reportId: $reportId)';
}


}

/// @nodoc
abstract mixin class $DeleteReportEventCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory $DeleteReportEventCopyWith(DeleteReportEvent value, $Res Function(DeleteReportEvent) _then) = _$DeleteReportEventCopyWithImpl;
@useResult
$Res call({
 String reportId
});




}
/// @nodoc
class _$DeleteReportEventCopyWithImpl<$Res>
    implements $DeleteReportEventCopyWith<$Res> {
  _$DeleteReportEventCopyWithImpl(this._self, this._then);

  final DeleteReportEvent _self;
  final $Res Function(DeleteReportEvent) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reportId = null,}) {
  return _then(DeleteReportEvent(
reportId: null == reportId ? _self.reportId : reportId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class VoteReportEvent implements ReportsEvent {
  const VoteReportEvent({required this.reportId, required this.voteType});
  

 final  String reportId;
 final  String voteType;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoteReportEventCopyWith<VoteReportEvent> get copyWith => _$VoteReportEventCopyWithImpl<VoteReportEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoteReportEvent&&(identical(other.reportId, reportId) || other.reportId == reportId)&&(identical(other.voteType, voteType) || other.voteType == voteType));
}


@override
int get hashCode => Object.hash(runtimeType,reportId,voteType);

@override
String toString() {
  return 'ReportsEvent.vote(reportId: $reportId, voteType: $voteType)';
}


}

/// @nodoc
abstract mixin class $VoteReportEventCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory $VoteReportEventCopyWith(VoteReportEvent value, $Res Function(VoteReportEvent) _then) = _$VoteReportEventCopyWithImpl;
@useResult
$Res call({
 String reportId, String voteType
});




}
/// @nodoc
class _$VoteReportEventCopyWithImpl<$Res>
    implements $VoteReportEventCopyWith<$Res> {
  _$VoteReportEventCopyWithImpl(this._self, this._then);

  final VoteReportEvent _self;
  final $Res Function(VoteReportEvent) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reportId = null,Object? voteType = null,}) {
  return _then(VoteReportEvent(
reportId: null == reportId ? _self.reportId : reportId // ignore: cast_nullable_to_non_nullable
as String,voteType: null == voteType ? _self.voteType : voteType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class FilterReportsEvent implements ReportsEvent {
  const FilterReportsEvent({required final  Map<String, dynamic> filters}): _filters = filters;
  

 final  Map<String, dynamic> _filters;
 Map<String, dynamic> get filters {
  if (_filters is EqualUnmodifiableMapView) return _filters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_filters);
}


/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterReportsEventCopyWith<FilterReportsEvent> get copyWith => _$FilterReportsEventCopyWithImpl<FilterReportsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterReportsEvent&&const DeepCollectionEquality().equals(other._filters, _filters));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_filters));

@override
String toString() {
  return 'ReportsEvent.filter(filters: $filters)';
}


}

/// @nodoc
abstract mixin class $FilterReportsEventCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory $FilterReportsEventCopyWith(FilterReportsEvent value, $Res Function(FilterReportsEvent) _then) = _$FilterReportsEventCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> filters
});




}
/// @nodoc
class _$FilterReportsEventCopyWithImpl<$Res>
    implements $FilterReportsEventCopyWith<$Res> {
  _$FilterReportsEventCopyWithImpl(this._self, this._then);

  final FilterReportsEvent _self;
  final $Res Function(FilterReportsEvent) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filters = null,}) {
  return _then(FilterReportsEvent(
filters: null == filters ? _self._filters : filters // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
