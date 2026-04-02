// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reports_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReportsState _$ReportsStateFromJson(Map<String, dynamic> json) {
  return _ReportsState.fromJson(json);
}

/// @nodoc
mixin _$ReportsState {
  List<Map<String, dynamic>> get reports => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isRefreshing => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  DateTime? get lastUpdated => throw _privateConstructorUsedError;
  Map<String, dynamic> get filters => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ReportsStateCopyWith<ReportsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportsStateCopyWith<$Res> {
  factory $ReportsStateCopyWith(
          ReportsState value, $Res Function(ReportsState) then) =
      _$ReportsStateCopyWithImpl<$Res, ReportsState>;
  @useResult
  $Res call(
      {List<Map<String, dynamic>> reports,
      bool isLoading,
      bool isRefreshing,
      String? error,
      DateTime? lastUpdated,
      Map<String, dynamic> filters});
}

/// @nodoc
class _$ReportsStateCopyWithImpl<$Res, $Val extends ReportsState>
    implements $ReportsStateCopyWith<$Res> {
  _$ReportsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reports = null,
    Object? isLoading = null,
    Object? isRefreshing = null,
    Object? error = freezed,
    Object? lastUpdated = freezed,
    Object? filters = null,
  }) {
    return _then(_value.copyWith(
      reports: null == reports
          ? _value.reports
          : reports // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isRefreshing: null == isRefreshing
          ? _value.isRefreshing
          : isRefreshing // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      filters: null == filters
          ? _value.filters
          : filters // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReportsStateImplCopyWith<$Res>
    implements $ReportsStateCopyWith<$Res> {
  factory _$$ReportsStateImplCopyWith(
          _$ReportsStateImpl value, $Res Function(_$ReportsStateImpl) then) =
      __$$ReportsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<Map<String, dynamic>> reports,
      bool isLoading,
      bool isRefreshing,
      String? error,
      DateTime? lastUpdated,
      Map<String, dynamic> filters});
}

/// @nodoc
class __$$ReportsStateImplCopyWithImpl<$Res>
    extends _$ReportsStateCopyWithImpl<$Res, _$ReportsStateImpl>
    implements _$$ReportsStateImplCopyWith<$Res> {
  __$$ReportsStateImplCopyWithImpl(
      _$ReportsStateImpl _value, $Res Function(_$ReportsStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reports = null,
    Object? isLoading = null,
    Object? isRefreshing = null,
    Object? error = freezed,
    Object? lastUpdated = freezed,
    Object? filters = null,
  }) {
    return _then(_$ReportsStateImpl(
      reports: null == reports
          ? _value._reports
          : reports // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isRefreshing: null == isRefreshing
          ? _value.isRefreshing
          : isRefreshing // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      filters: null == filters
          ? _value._filters
          : filters // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReportsStateImpl implements _ReportsState {
  const _$ReportsStateImpl(
      {final List<Map<String, dynamic>> reports = const [],
      this.isLoading = false,
      this.isRefreshing = false,
      this.error = null,
      this.lastUpdated = null,
      final Map<String, dynamic> filters = const {}})
      : _reports = reports,
        _filters = filters;

  factory _$ReportsStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReportsStateImplFromJson(json);

  final List<Map<String, dynamic>> _reports;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get reports {
    if (_reports is EqualUnmodifiableListView) return _reports;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reports);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isRefreshing;
  @override
  @JsonKey()
  final String? error;
  @override
  @JsonKey()
  final DateTime? lastUpdated;
  final Map<String, dynamic> _filters;
  @override
  @JsonKey()
  Map<String, dynamic> get filters {
    if (_filters is EqualUnmodifiableMapView) return _filters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_filters);
  }

  @override
  String toString() {
    return 'ReportsState(reports: $reports, isLoading: $isLoading, isRefreshing: $isRefreshing, error: $error, lastUpdated: $lastUpdated, filters: $filters)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportsStateImpl &&
            const DeepCollectionEquality().equals(other._reports, _reports) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isRefreshing, isRefreshing) ||
                other.isRefreshing == isRefreshing) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            const DeepCollectionEquality().equals(other._filters, _filters));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_reports),
      isLoading,
      isRefreshing,
      error,
      lastUpdated,
      const DeepCollectionEquality().hash(_filters));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportsStateImplCopyWith<_$ReportsStateImpl> get copyWith =>
      __$$ReportsStateImplCopyWithImpl<_$ReportsStateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReportsStateImplToJson(
      this,
    );
  }
}

abstract class _ReportsState implements ReportsState {
  const factory _ReportsState(
      {final List<Map<String, dynamic>> reports,
      final bool isLoading,
      final bool isRefreshing,
      final String? error,
      final DateTime? lastUpdated,
      final Map<String, dynamic> filters}) = _$ReportsStateImpl;

  factory _ReportsState.fromJson(Map<String, dynamic> json) =
      _$ReportsStateImpl.fromJson;

  @override
  List<Map<String, dynamic>> get reports;
  @override
  bool get isLoading;
  @override
  bool get isRefreshing;
  @override
  String? get error;
  @override
  DateTime? get lastUpdated;
  @override
  Map<String, dynamic> get filters;
  @override
  @JsonKey(ignore: true)
  _$$ReportsStateImplCopyWith<_$ReportsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ReportsEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() refresh,
    required TResult Function(String description, mp.Position position,
            String address, List<String> mediaUrls)
        create,
    required TResult Function(String reportId, Map<String, dynamic> data)
        update,
    required TResult Function(String reportId) delete,
    required TResult Function(String reportId, String voteType) vote,
    required TResult Function(Map<String, dynamic> filters) filter,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? refresh,
    TResult? Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult? Function(String reportId, Map<String, dynamic> data)? update,
    TResult? Function(String reportId)? delete,
    TResult? Function(String reportId, String voteType)? vote,
    TResult? Function(Map<String, dynamic> filters)? filter,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? refresh,
    TResult Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult Function(String reportId, Map<String, dynamic> data)? update,
    TResult Function(String reportId)? delete,
    TResult Function(String reportId, String voteType)? vote,
    TResult Function(Map<String, dynamic> filters)? filter,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadReportsEvent value) load,
    required TResult Function(RefreshReportsEvent value) refresh,
    required TResult Function(CreateReportEvent value) create,
    required TResult Function(UpdateReportEvent value) update,
    required TResult Function(DeleteReportEvent value) delete,
    required TResult Function(VoteReportEvent value) vote,
    required TResult Function(FilterReportsEvent value) filter,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadReportsEvent value)? load,
    TResult? Function(RefreshReportsEvent value)? refresh,
    TResult? Function(CreateReportEvent value)? create,
    TResult? Function(UpdateReportEvent value)? update,
    TResult? Function(DeleteReportEvent value)? delete,
    TResult? Function(VoteReportEvent value)? vote,
    TResult? Function(FilterReportsEvent value)? filter,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadReportsEvent value)? load,
    TResult Function(RefreshReportsEvent value)? refresh,
    TResult Function(CreateReportEvent value)? create,
    TResult Function(UpdateReportEvent value)? update,
    TResult Function(DeleteReportEvent value)? delete,
    TResult Function(VoteReportEvent value)? vote,
    TResult Function(FilterReportsEvent value)? filter,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportsEventCopyWith<$Res> {
  factory $ReportsEventCopyWith(
          ReportsEvent value, $Res Function(ReportsEvent) then) =
      _$ReportsEventCopyWithImpl<$Res, ReportsEvent>;
}

/// @nodoc
class _$ReportsEventCopyWithImpl<$Res, $Val extends ReportsEvent>
    implements $ReportsEventCopyWith<$Res> {
  _$ReportsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$LoadReportsEventImplCopyWith<$Res> {
  factory _$$LoadReportsEventImplCopyWith(_$LoadReportsEventImpl value,
          $Res Function(_$LoadReportsEventImpl) then) =
      __$$LoadReportsEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadReportsEventImplCopyWithImpl<$Res>
    extends _$ReportsEventCopyWithImpl<$Res, _$LoadReportsEventImpl>
    implements _$$LoadReportsEventImplCopyWith<$Res> {
  __$$LoadReportsEventImplCopyWithImpl(_$LoadReportsEventImpl _value,
      $Res Function(_$LoadReportsEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadReportsEventImpl implements LoadReportsEvent {
  const _$LoadReportsEventImpl();

  @override
  String toString() {
    return 'ReportsEvent.load()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadReportsEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() refresh,
    required TResult Function(String description, mp.Position position,
            String address, List<String> mediaUrls)
        create,
    required TResult Function(String reportId, Map<String, dynamic> data)
        update,
    required TResult Function(String reportId) delete,
    required TResult Function(String reportId, String voteType) vote,
    required TResult Function(Map<String, dynamic> filters) filter,
  }) {
    return load();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? refresh,
    TResult? Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult? Function(String reportId, Map<String, dynamic> data)? update,
    TResult? Function(String reportId)? delete,
    TResult? Function(String reportId, String voteType)? vote,
    TResult? Function(Map<String, dynamic> filters)? filter,
  }) {
    return load?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? refresh,
    TResult Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult Function(String reportId, Map<String, dynamic> data)? update,
    TResult Function(String reportId)? delete,
    TResult Function(String reportId, String voteType)? vote,
    TResult Function(Map<String, dynamic> filters)? filter,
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
    required TResult Function(LoadReportsEvent value) load,
    required TResult Function(RefreshReportsEvent value) refresh,
    required TResult Function(CreateReportEvent value) create,
    required TResult Function(UpdateReportEvent value) update,
    required TResult Function(DeleteReportEvent value) delete,
    required TResult Function(VoteReportEvent value) vote,
    required TResult Function(FilterReportsEvent value) filter,
  }) {
    return load(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadReportsEvent value)? load,
    TResult? Function(RefreshReportsEvent value)? refresh,
    TResult? Function(CreateReportEvent value)? create,
    TResult? Function(UpdateReportEvent value)? update,
    TResult? Function(DeleteReportEvent value)? delete,
    TResult? Function(VoteReportEvent value)? vote,
    TResult? Function(FilterReportsEvent value)? filter,
  }) {
    return load?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadReportsEvent value)? load,
    TResult Function(RefreshReportsEvent value)? refresh,
    TResult Function(CreateReportEvent value)? create,
    TResult Function(UpdateReportEvent value)? update,
    TResult Function(DeleteReportEvent value)? delete,
    TResult Function(VoteReportEvent value)? vote,
    TResult Function(FilterReportsEvent value)? filter,
    required TResult orElse(),
  }) {
    if (load != null) {
      return load(this);
    }
    return orElse();
  }
}

abstract class LoadReportsEvent implements ReportsEvent {
  const factory LoadReportsEvent() = _$LoadReportsEventImpl;
}

/// @nodoc
abstract class _$$RefreshReportsEventImplCopyWith<$Res> {
  factory _$$RefreshReportsEventImplCopyWith(_$RefreshReportsEventImpl value,
          $Res Function(_$RefreshReportsEventImpl) then) =
      __$$RefreshReportsEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RefreshReportsEventImplCopyWithImpl<$Res>
    extends _$ReportsEventCopyWithImpl<$Res, _$RefreshReportsEventImpl>
    implements _$$RefreshReportsEventImplCopyWith<$Res> {
  __$$RefreshReportsEventImplCopyWithImpl(_$RefreshReportsEventImpl _value,
      $Res Function(_$RefreshReportsEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$RefreshReportsEventImpl implements RefreshReportsEvent {
  const _$RefreshReportsEventImpl();

  @override
  String toString() {
    return 'ReportsEvent.refresh()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RefreshReportsEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() refresh,
    required TResult Function(String description, mp.Position position,
            String address, List<String> mediaUrls)
        create,
    required TResult Function(String reportId, Map<String, dynamic> data)
        update,
    required TResult Function(String reportId) delete,
    required TResult Function(String reportId, String voteType) vote,
    required TResult Function(Map<String, dynamic> filters) filter,
  }) {
    return refresh();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? refresh,
    TResult? Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult? Function(String reportId, Map<String, dynamic> data)? update,
    TResult? Function(String reportId)? delete,
    TResult? Function(String reportId, String voteType)? vote,
    TResult? Function(Map<String, dynamic> filters)? filter,
  }) {
    return refresh?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? refresh,
    TResult Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult Function(String reportId, Map<String, dynamic> data)? update,
    TResult Function(String reportId)? delete,
    TResult Function(String reportId, String voteType)? vote,
    TResult Function(Map<String, dynamic> filters)? filter,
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
    required TResult Function(LoadReportsEvent value) load,
    required TResult Function(RefreshReportsEvent value) refresh,
    required TResult Function(CreateReportEvent value) create,
    required TResult Function(UpdateReportEvent value) update,
    required TResult Function(DeleteReportEvent value) delete,
    required TResult Function(VoteReportEvent value) vote,
    required TResult Function(FilterReportsEvent value) filter,
  }) {
    return refresh(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadReportsEvent value)? load,
    TResult? Function(RefreshReportsEvent value)? refresh,
    TResult? Function(CreateReportEvent value)? create,
    TResult? Function(UpdateReportEvent value)? update,
    TResult? Function(DeleteReportEvent value)? delete,
    TResult? Function(VoteReportEvent value)? vote,
    TResult? Function(FilterReportsEvent value)? filter,
  }) {
    return refresh?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadReportsEvent value)? load,
    TResult Function(RefreshReportsEvent value)? refresh,
    TResult Function(CreateReportEvent value)? create,
    TResult Function(UpdateReportEvent value)? update,
    TResult Function(DeleteReportEvent value)? delete,
    TResult Function(VoteReportEvent value)? vote,
    TResult Function(FilterReportsEvent value)? filter,
    required TResult orElse(),
  }) {
    if (refresh != null) {
      return refresh(this);
    }
    return orElse();
  }
}

abstract class RefreshReportsEvent implements ReportsEvent {
  const factory RefreshReportsEvent() = _$RefreshReportsEventImpl;
}

/// @nodoc
abstract class _$$CreateReportEventImplCopyWith<$Res> {
  factory _$$CreateReportEventImplCopyWith(_$CreateReportEventImpl value,
          $Res Function(_$CreateReportEventImpl) then) =
      __$$CreateReportEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {String description,
      mp.Position position,
      String address,
      List<String> mediaUrls});
}

/// @nodoc
class __$$CreateReportEventImplCopyWithImpl<$Res>
    extends _$ReportsEventCopyWithImpl<$Res, _$CreateReportEventImpl>
    implements _$$CreateReportEventImplCopyWith<$Res> {
  __$$CreateReportEventImplCopyWithImpl(_$CreateReportEventImpl _value,
      $Res Function(_$CreateReportEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
    Object? position = null,
    Object? address = null,
    Object? mediaUrls = null,
  }) {
    return _then(_$CreateReportEventImpl(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      position: null == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as mp.Position,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      mediaUrls: null == mediaUrls
          ? _value._mediaUrls
          : mediaUrls // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$CreateReportEventImpl implements CreateReportEvent {
  const _$CreateReportEventImpl(
      {required this.description,
      required this.position,
      required this.address,
      final List<String> mediaUrls = const []})
      : _mediaUrls = mediaUrls;

  @override
  final String description;
  @override
  final mp.Position position;
  @override
  final String address;
  final List<String> _mediaUrls;
  @override
  @JsonKey()
  List<String> get mediaUrls {
    if (_mediaUrls is EqualUnmodifiableListView) return _mediaUrls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mediaUrls);
  }

  @override
  String toString() {
    return 'ReportsEvent.create(description: $description, position: $position, address: $address, mediaUrls: $mediaUrls)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateReportEventImpl &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other.position, position) &&
            (identical(other.address, address) || other.address == address) &&
            const DeepCollectionEquality()
                .equals(other._mediaUrls, _mediaUrls));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      description,
      const DeepCollectionEquality().hash(position),
      address,
      const DeepCollectionEquality().hash(_mediaUrls));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateReportEventImplCopyWith<_$CreateReportEventImpl> get copyWith =>
      __$$CreateReportEventImplCopyWithImpl<_$CreateReportEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() refresh,
    required TResult Function(String description, mp.Position position,
            String address, List<String> mediaUrls)
        create,
    required TResult Function(String reportId, Map<String, dynamic> data)
        update,
    required TResult Function(String reportId) delete,
    required TResult Function(String reportId, String voteType) vote,
    required TResult Function(Map<String, dynamic> filters) filter,
  }) {
    return create(description, position, address, mediaUrls);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? refresh,
    TResult? Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult? Function(String reportId, Map<String, dynamic> data)? update,
    TResult? Function(String reportId)? delete,
    TResult? Function(String reportId, String voteType)? vote,
    TResult? Function(Map<String, dynamic> filters)? filter,
  }) {
    return create?.call(description, position, address, mediaUrls);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? refresh,
    TResult Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult Function(String reportId, Map<String, dynamic> data)? update,
    TResult Function(String reportId)? delete,
    TResult Function(String reportId, String voteType)? vote,
    TResult Function(Map<String, dynamic> filters)? filter,
    required TResult orElse(),
  }) {
    if (create != null) {
      return create(description, position, address, mediaUrls);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadReportsEvent value) load,
    required TResult Function(RefreshReportsEvent value) refresh,
    required TResult Function(CreateReportEvent value) create,
    required TResult Function(UpdateReportEvent value) update,
    required TResult Function(DeleteReportEvent value) delete,
    required TResult Function(VoteReportEvent value) vote,
    required TResult Function(FilterReportsEvent value) filter,
  }) {
    return create(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadReportsEvent value)? load,
    TResult? Function(RefreshReportsEvent value)? refresh,
    TResult? Function(CreateReportEvent value)? create,
    TResult? Function(UpdateReportEvent value)? update,
    TResult? Function(DeleteReportEvent value)? delete,
    TResult? Function(VoteReportEvent value)? vote,
    TResult? Function(FilterReportsEvent value)? filter,
  }) {
    return create?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadReportsEvent value)? load,
    TResult Function(RefreshReportsEvent value)? refresh,
    TResult Function(CreateReportEvent value)? create,
    TResult Function(UpdateReportEvent value)? update,
    TResult Function(DeleteReportEvent value)? delete,
    TResult Function(VoteReportEvent value)? vote,
    TResult Function(FilterReportsEvent value)? filter,
    required TResult orElse(),
  }) {
    if (create != null) {
      return create(this);
    }
    return orElse();
  }
}

abstract class CreateReportEvent implements ReportsEvent {
  const factory CreateReportEvent(
      {required final String description,
      required final mp.Position position,
      required final String address,
      final List<String> mediaUrls}) = _$CreateReportEventImpl;

  String get description;
  mp.Position get position;
  String get address;
  List<String> get mediaUrls;
  @JsonKey(ignore: true)
  _$$CreateReportEventImplCopyWith<_$CreateReportEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateReportEventImplCopyWith<$Res> {
  factory _$$UpdateReportEventImplCopyWith(_$UpdateReportEventImpl value,
          $Res Function(_$UpdateReportEventImpl) then) =
      __$$UpdateReportEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String reportId, Map<String, dynamic> data});
}

/// @nodoc
class __$$UpdateReportEventImplCopyWithImpl<$Res>
    extends _$ReportsEventCopyWithImpl<$Res, _$UpdateReportEventImpl>
    implements _$$UpdateReportEventImplCopyWith<$Res> {
  __$$UpdateReportEventImplCopyWithImpl(_$UpdateReportEventImpl _value,
      $Res Function(_$UpdateReportEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reportId = null,
    Object? data = null,
  }) {
    return _then(_$UpdateReportEventImpl(
      reportId: null == reportId
          ? _value.reportId
          : reportId // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc

class _$UpdateReportEventImpl implements UpdateReportEvent {
  const _$UpdateReportEventImpl(
      {required this.reportId, required final Map<String, dynamic> data})
      : _data = data;

  @override
  final String reportId;
  final Map<String, dynamic> _data;
  @override
  Map<String, dynamic> get data {
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_data);
  }

  @override
  String toString() {
    return 'ReportsEvent.update(reportId: $reportId, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateReportEventImpl &&
            (identical(other.reportId, reportId) ||
                other.reportId == reportId) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, reportId, const DeepCollectionEquality().hash(_data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateReportEventImplCopyWith<_$UpdateReportEventImpl> get copyWith =>
      __$$UpdateReportEventImplCopyWithImpl<_$UpdateReportEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() refresh,
    required TResult Function(String description, mp.Position position,
            String address, List<String> mediaUrls)
        create,
    required TResult Function(String reportId, Map<String, dynamic> data)
        update,
    required TResult Function(String reportId) delete,
    required TResult Function(String reportId, String voteType) vote,
    required TResult Function(Map<String, dynamic> filters) filter,
  }) {
    return update(reportId, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? refresh,
    TResult? Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult? Function(String reportId, Map<String, dynamic> data)? update,
    TResult? Function(String reportId)? delete,
    TResult? Function(String reportId, String voteType)? vote,
    TResult? Function(Map<String, dynamic> filters)? filter,
  }) {
    return update?.call(reportId, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? refresh,
    TResult Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult Function(String reportId, Map<String, dynamic> data)? update,
    TResult Function(String reportId)? delete,
    TResult Function(String reportId, String voteType)? vote,
    TResult Function(Map<String, dynamic> filters)? filter,
    required TResult orElse(),
  }) {
    if (update != null) {
      return update(reportId, data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadReportsEvent value) load,
    required TResult Function(RefreshReportsEvent value) refresh,
    required TResult Function(CreateReportEvent value) create,
    required TResult Function(UpdateReportEvent value) update,
    required TResult Function(DeleteReportEvent value) delete,
    required TResult Function(VoteReportEvent value) vote,
    required TResult Function(FilterReportsEvent value) filter,
  }) {
    return update(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadReportsEvent value)? load,
    TResult? Function(RefreshReportsEvent value)? refresh,
    TResult? Function(CreateReportEvent value)? create,
    TResult? Function(UpdateReportEvent value)? update,
    TResult? Function(DeleteReportEvent value)? delete,
    TResult? Function(VoteReportEvent value)? vote,
    TResult? Function(FilterReportsEvent value)? filter,
  }) {
    return update?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadReportsEvent value)? load,
    TResult Function(RefreshReportsEvent value)? refresh,
    TResult Function(CreateReportEvent value)? create,
    TResult Function(UpdateReportEvent value)? update,
    TResult Function(DeleteReportEvent value)? delete,
    TResult Function(VoteReportEvent value)? vote,
    TResult Function(FilterReportsEvent value)? filter,
    required TResult orElse(),
  }) {
    if (update != null) {
      return update(this);
    }
    return orElse();
  }
}

abstract class UpdateReportEvent implements ReportsEvent {
  const factory UpdateReportEvent(
      {required final String reportId,
      required final Map<String, dynamic> data}) = _$UpdateReportEventImpl;

  String get reportId;
  Map<String, dynamic> get data;
  @JsonKey(ignore: true)
  _$$UpdateReportEventImplCopyWith<_$UpdateReportEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeleteReportEventImplCopyWith<$Res> {
  factory _$$DeleteReportEventImplCopyWith(_$DeleteReportEventImpl value,
          $Res Function(_$DeleteReportEventImpl) then) =
      __$$DeleteReportEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String reportId});
}

/// @nodoc
class __$$DeleteReportEventImplCopyWithImpl<$Res>
    extends _$ReportsEventCopyWithImpl<$Res, _$DeleteReportEventImpl>
    implements _$$DeleteReportEventImplCopyWith<$Res> {
  __$$DeleteReportEventImplCopyWithImpl(_$DeleteReportEventImpl _value,
      $Res Function(_$DeleteReportEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reportId = null,
  }) {
    return _then(_$DeleteReportEventImpl(
      reportId: null == reportId
          ? _value.reportId
          : reportId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$DeleteReportEventImpl implements DeleteReportEvent {
  const _$DeleteReportEventImpl({required this.reportId});

  @override
  final String reportId;

  @override
  String toString() {
    return 'ReportsEvent.delete(reportId: $reportId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeleteReportEventImpl &&
            (identical(other.reportId, reportId) ||
                other.reportId == reportId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, reportId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeleteReportEventImplCopyWith<_$DeleteReportEventImpl> get copyWith =>
      __$$DeleteReportEventImplCopyWithImpl<_$DeleteReportEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() refresh,
    required TResult Function(String description, mp.Position position,
            String address, List<String> mediaUrls)
        create,
    required TResult Function(String reportId, Map<String, dynamic> data)
        update,
    required TResult Function(String reportId) delete,
    required TResult Function(String reportId, String voteType) vote,
    required TResult Function(Map<String, dynamic> filters) filter,
  }) {
    return delete(reportId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? refresh,
    TResult? Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult? Function(String reportId, Map<String, dynamic> data)? update,
    TResult? Function(String reportId)? delete,
    TResult? Function(String reportId, String voteType)? vote,
    TResult? Function(Map<String, dynamic> filters)? filter,
  }) {
    return delete?.call(reportId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? refresh,
    TResult Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult Function(String reportId, Map<String, dynamic> data)? update,
    TResult Function(String reportId)? delete,
    TResult Function(String reportId, String voteType)? vote,
    TResult Function(Map<String, dynamic> filters)? filter,
    required TResult orElse(),
  }) {
    if (delete != null) {
      return delete(reportId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadReportsEvent value) load,
    required TResult Function(RefreshReportsEvent value) refresh,
    required TResult Function(CreateReportEvent value) create,
    required TResult Function(UpdateReportEvent value) update,
    required TResult Function(DeleteReportEvent value) delete,
    required TResult Function(VoteReportEvent value) vote,
    required TResult Function(FilterReportsEvent value) filter,
  }) {
    return delete(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadReportsEvent value)? load,
    TResult? Function(RefreshReportsEvent value)? refresh,
    TResult? Function(CreateReportEvent value)? create,
    TResult? Function(UpdateReportEvent value)? update,
    TResult? Function(DeleteReportEvent value)? delete,
    TResult? Function(VoteReportEvent value)? vote,
    TResult? Function(FilterReportsEvent value)? filter,
  }) {
    return delete?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadReportsEvent value)? load,
    TResult Function(RefreshReportsEvent value)? refresh,
    TResult Function(CreateReportEvent value)? create,
    TResult Function(UpdateReportEvent value)? update,
    TResult Function(DeleteReportEvent value)? delete,
    TResult Function(VoteReportEvent value)? vote,
    TResult Function(FilterReportsEvent value)? filter,
    required TResult orElse(),
  }) {
    if (delete != null) {
      return delete(this);
    }
    return orElse();
  }
}

abstract class DeleteReportEvent implements ReportsEvent {
  const factory DeleteReportEvent({required final String reportId}) =
      _$DeleteReportEventImpl;

  String get reportId;
  @JsonKey(ignore: true)
  _$$DeleteReportEventImplCopyWith<_$DeleteReportEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VoteReportEventImplCopyWith<$Res> {
  factory _$$VoteReportEventImplCopyWith(_$VoteReportEventImpl value,
          $Res Function(_$VoteReportEventImpl) then) =
      __$$VoteReportEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String reportId, String voteType});
}

/// @nodoc
class __$$VoteReportEventImplCopyWithImpl<$Res>
    extends _$ReportsEventCopyWithImpl<$Res, _$VoteReportEventImpl>
    implements _$$VoteReportEventImplCopyWith<$Res> {
  __$$VoteReportEventImplCopyWithImpl(
      _$VoteReportEventImpl _value, $Res Function(_$VoteReportEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reportId = null,
    Object? voteType = null,
  }) {
    return _then(_$VoteReportEventImpl(
      reportId: null == reportId
          ? _value.reportId
          : reportId // ignore: cast_nullable_to_non_nullable
              as String,
      voteType: null == voteType
          ? _value.voteType
          : voteType // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$VoteReportEventImpl implements VoteReportEvent {
  const _$VoteReportEventImpl({required this.reportId, required this.voteType});

  @override
  final String reportId;
  @override
  final String voteType;

  @override
  String toString() {
    return 'ReportsEvent.vote(reportId: $reportId, voteType: $voteType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VoteReportEventImpl &&
            (identical(other.reportId, reportId) ||
                other.reportId == reportId) &&
            (identical(other.voteType, voteType) ||
                other.voteType == voteType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, reportId, voteType);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VoteReportEventImplCopyWith<_$VoteReportEventImpl> get copyWith =>
      __$$VoteReportEventImplCopyWithImpl<_$VoteReportEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() refresh,
    required TResult Function(String description, mp.Position position,
            String address, List<String> mediaUrls)
        create,
    required TResult Function(String reportId, Map<String, dynamic> data)
        update,
    required TResult Function(String reportId) delete,
    required TResult Function(String reportId, String voteType) vote,
    required TResult Function(Map<String, dynamic> filters) filter,
  }) {
    return vote(reportId, voteType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? refresh,
    TResult? Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult? Function(String reportId, Map<String, dynamic> data)? update,
    TResult? Function(String reportId)? delete,
    TResult? Function(String reportId, String voteType)? vote,
    TResult? Function(Map<String, dynamic> filters)? filter,
  }) {
    return vote?.call(reportId, voteType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? refresh,
    TResult Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult Function(String reportId, Map<String, dynamic> data)? update,
    TResult Function(String reportId)? delete,
    TResult Function(String reportId, String voteType)? vote,
    TResult Function(Map<String, dynamic> filters)? filter,
    required TResult orElse(),
  }) {
    if (vote != null) {
      return vote(reportId, voteType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadReportsEvent value) load,
    required TResult Function(RefreshReportsEvent value) refresh,
    required TResult Function(CreateReportEvent value) create,
    required TResult Function(UpdateReportEvent value) update,
    required TResult Function(DeleteReportEvent value) delete,
    required TResult Function(VoteReportEvent value) vote,
    required TResult Function(FilterReportsEvent value) filter,
  }) {
    return vote(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadReportsEvent value)? load,
    TResult? Function(RefreshReportsEvent value)? refresh,
    TResult? Function(CreateReportEvent value)? create,
    TResult? Function(UpdateReportEvent value)? update,
    TResult? Function(DeleteReportEvent value)? delete,
    TResult? Function(VoteReportEvent value)? vote,
    TResult? Function(FilterReportsEvent value)? filter,
  }) {
    return vote?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadReportsEvent value)? load,
    TResult Function(RefreshReportsEvent value)? refresh,
    TResult Function(CreateReportEvent value)? create,
    TResult Function(UpdateReportEvent value)? update,
    TResult Function(DeleteReportEvent value)? delete,
    TResult Function(VoteReportEvent value)? vote,
    TResult Function(FilterReportsEvent value)? filter,
    required TResult orElse(),
  }) {
    if (vote != null) {
      return vote(this);
    }
    return orElse();
  }
}

abstract class VoteReportEvent implements ReportsEvent {
  const factory VoteReportEvent(
      {required final String reportId,
      required final String voteType}) = _$VoteReportEventImpl;

  String get reportId;
  String get voteType;
  @JsonKey(ignore: true)
  _$$VoteReportEventImplCopyWith<_$VoteReportEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FilterReportsEventImplCopyWith<$Res> {
  factory _$$FilterReportsEventImplCopyWith(_$FilterReportsEventImpl value,
          $Res Function(_$FilterReportsEventImpl) then) =
      __$$FilterReportsEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Map<String, dynamic> filters});
}

/// @nodoc
class __$$FilterReportsEventImplCopyWithImpl<$Res>
    extends _$ReportsEventCopyWithImpl<$Res, _$FilterReportsEventImpl>
    implements _$$FilterReportsEventImplCopyWith<$Res> {
  __$$FilterReportsEventImplCopyWithImpl(_$FilterReportsEventImpl _value,
      $Res Function(_$FilterReportsEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filters = null,
  }) {
    return _then(_$FilterReportsEventImpl(
      filters: null == filters
          ? _value._filters
          : filters // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc

class _$FilterReportsEventImpl implements FilterReportsEvent {
  const _$FilterReportsEventImpl({required final Map<String, dynamic> filters})
      : _filters = filters;

  final Map<String, dynamic> _filters;
  @override
  Map<String, dynamic> get filters {
    if (_filters is EqualUnmodifiableMapView) return _filters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_filters);
  }

  @override
  String toString() {
    return 'ReportsEvent.filter(filters: $filters)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FilterReportsEventImpl &&
            const DeepCollectionEquality().equals(other._filters, _filters));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_filters));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FilterReportsEventImplCopyWith<_$FilterReportsEventImpl> get copyWith =>
      __$$FilterReportsEventImplCopyWithImpl<_$FilterReportsEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function() refresh,
    required TResult Function(String description, mp.Position position,
            String address, List<String> mediaUrls)
        create,
    required TResult Function(String reportId, Map<String, dynamic> data)
        update,
    required TResult Function(String reportId) delete,
    required TResult Function(String reportId, String voteType) vote,
    required TResult Function(Map<String, dynamic> filters) filter,
  }) {
    return filter(filters);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function()? refresh,
    TResult? Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult? Function(String reportId, Map<String, dynamic> data)? update,
    TResult? Function(String reportId)? delete,
    TResult? Function(String reportId, String voteType)? vote,
    TResult? Function(Map<String, dynamic> filters)? filter,
  }) {
    return filter?.call(filters);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function()? refresh,
    TResult Function(String description, mp.Position position, String address,
            List<String> mediaUrls)?
        create,
    TResult Function(String reportId, Map<String, dynamic> data)? update,
    TResult Function(String reportId)? delete,
    TResult Function(String reportId, String voteType)? vote,
    TResult Function(Map<String, dynamic> filters)? filter,
    required TResult orElse(),
  }) {
    if (filter != null) {
      return filter(filters);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadReportsEvent value) load,
    required TResult Function(RefreshReportsEvent value) refresh,
    required TResult Function(CreateReportEvent value) create,
    required TResult Function(UpdateReportEvent value) update,
    required TResult Function(DeleteReportEvent value) delete,
    required TResult Function(VoteReportEvent value) vote,
    required TResult Function(FilterReportsEvent value) filter,
  }) {
    return filter(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadReportsEvent value)? load,
    TResult? Function(RefreshReportsEvent value)? refresh,
    TResult? Function(CreateReportEvent value)? create,
    TResult? Function(UpdateReportEvent value)? update,
    TResult? Function(DeleteReportEvent value)? delete,
    TResult? Function(VoteReportEvent value)? vote,
    TResult? Function(FilterReportsEvent value)? filter,
  }) {
    return filter?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadReportsEvent value)? load,
    TResult Function(RefreshReportsEvent value)? refresh,
    TResult Function(CreateReportEvent value)? create,
    TResult Function(UpdateReportEvent value)? update,
    TResult Function(DeleteReportEvent value)? delete,
    TResult Function(VoteReportEvent value)? vote,
    TResult Function(FilterReportsEvent value)? filter,
    required TResult orElse(),
  }) {
    if (filter != null) {
      return filter(this);
    }
    return orElse();
  }
}

abstract class FilterReportsEvent implements ReportsEvent {
  const factory FilterReportsEvent(
      {required final Map<String, dynamic> filters}) = _$FilterReportsEventImpl;

  Map<String, dynamic> get filters;
  @JsonKey(ignore: true)
  _$$FilterReportsEventImplCopyWith<_$FilterReportsEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
