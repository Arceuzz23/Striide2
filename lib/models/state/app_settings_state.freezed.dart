// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_settings_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppSettingsState {

 ThemeMode get themeMode; bool get notificationsEnabled; bool get locationServicesEnabled; bool get analyticsEnabled; String get language; bool get biometricAuthEnabled; bool get isLoading; String? get error; DateTime? get lastUpdated;
/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsStateCopyWith<AppSettingsState> get copyWith => _$AppSettingsStateCopyWithImpl<AppSettingsState>(this as AppSettingsState, _$identity);

  /// Serializes this AppSettingsState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettingsState&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.notificationsEnabled, notificationsEnabled) || other.notificationsEnabled == notificationsEnabled)&&(identical(other.locationServicesEnabled, locationServicesEnabled) || other.locationServicesEnabled == locationServicesEnabled)&&(identical(other.analyticsEnabled, analyticsEnabled) || other.analyticsEnabled == analyticsEnabled)&&(identical(other.language, language) || other.language == language)&&(identical(other.biometricAuthEnabled, biometricAuthEnabled) || other.biometricAuthEnabled == biometricAuthEnabled)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,themeMode,notificationsEnabled,locationServicesEnabled,analyticsEnabled,language,biometricAuthEnabled,isLoading,error,lastUpdated);

@override
String toString() {
  return 'AppSettingsState(themeMode: $themeMode, notificationsEnabled: $notificationsEnabled, locationServicesEnabled: $locationServicesEnabled, analyticsEnabled: $analyticsEnabled, language: $language, biometricAuthEnabled: $biometricAuthEnabled, isLoading: $isLoading, error: $error, lastUpdated: $lastUpdated)';
}


}

/// @nodoc
abstract mixin class $AppSettingsStateCopyWith<$Res>  {
  factory $AppSettingsStateCopyWith(AppSettingsState value, $Res Function(AppSettingsState) _then) = _$AppSettingsStateCopyWithImpl;
@useResult
$Res call({
 ThemeMode themeMode, bool notificationsEnabled, bool locationServicesEnabled, bool analyticsEnabled, String language, bool biometricAuthEnabled, bool isLoading, String? error, DateTime? lastUpdated
});




}
/// @nodoc
class _$AppSettingsStateCopyWithImpl<$Res>
    implements $AppSettingsStateCopyWith<$Res> {
  _$AppSettingsStateCopyWithImpl(this._self, this._then);

  final AppSettingsState _self;
  final $Res Function(AppSettingsState) _then;

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? themeMode = null,Object? notificationsEnabled = null,Object? locationServicesEnabled = null,Object? analyticsEnabled = null,Object? language = null,Object? biometricAuthEnabled = null,Object? isLoading = null,Object? error = freezed,Object? lastUpdated = freezed,}) {
  return _then(_self.copyWith(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,notificationsEnabled: null == notificationsEnabled ? _self.notificationsEnabled : notificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,locationServicesEnabled: null == locationServicesEnabled ? _self.locationServicesEnabled : locationServicesEnabled // ignore: cast_nullable_to_non_nullable
as bool,analyticsEnabled: null == analyticsEnabled ? _self.analyticsEnabled : analyticsEnabled // ignore: cast_nullable_to_non_nullable
as bool,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,biometricAuthEnabled: null == biometricAuthEnabled ? _self.biometricAuthEnabled : biometricAuthEnabled // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppSettingsState].
extension AppSettingsStatePatterns on AppSettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppSettingsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppSettingsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppSettingsState value)  $default,){
final _that = this;
switch (_that) {
case _AppSettingsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppSettingsState value)?  $default,){
final _that = this;
switch (_that) {
case _AppSettingsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ThemeMode themeMode,  bool notificationsEnabled,  bool locationServicesEnabled,  bool analyticsEnabled,  String language,  bool biometricAuthEnabled,  bool isLoading,  String? error,  DateTime? lastUpdated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppSettingsState() when $default != null:
return $default(_that.themeMode,_that.notificationsEnabled,_that.locationServicesEnabled,_that.analyticsEnabled,_that.language,_that.biometricAuthEnabled,_that.isLoading,_that.error,_that.lastUpdated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ThemeMode themeMode,  bool notificationsEnabled,  bool locationServicesEnabled,  bool analyticsEnabled,  String language,  bool biometricAuthEnabled,  bool isLoading,  String? error,  DateTime? lastUpdated)  $default,) {final _that = this;
switch (_that) {
case _AppSettingsState():
return $default(_that.themeMode,_that.notificationsEnabled,_that.locationServicesEnabled,_that.analyticsEnabled,_that.language,_that.biometricAuthEnabled,_that.isLoading,_that.error,_that.lastUpdated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ThemeMode themeMode,  bool notificationsEnabled,  bool locationServicesEnabled,  bool analyticsEnabled,  String language,  bool biometricAuthEnabled,  bool isLoading,  String? error,  DateTime? lastUpdated)?  $default,) {final _that = this;
switch (_that) {
case _AppSettingsState() when $default != null:
return $default(_that.themeMode,_that.notificationsEnabled,_that.locationServicesEnabled,_that.analyticsEnabled,_that.language,_that.biometricAuthEnabled,_that.isLoading,_that.error,_that.lastUpdated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppSettingsState implements AppSettingsState {
  const _AppSettingsState({this.themeMode = ThemeMode.light, this.notificationsEnabled = true, this.locationServicesEnabled = true, this.analyticsEnabled = true, this.language = 'en', this.biometricAuthEnabled = false, this.isLoading = false, this.error = null, this.lastUpdated = null});
  factory _AppSettingsState.fromJson(Map<String, dynamic> json) => _$AppSettingsStateFromJson(json);

@override@JsonKey() final  ThemeMode themeMode;
@override@JsonKey() final  bool notificationsEnabled;
@override@JsonKey() final  bool locationServicesEnabled;
@override@JsonKey() final  bool analyticsEnabled;
@override@JsonKey() final  String language;
@override@JsonKey() final  bool biometricAuthEnabled;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  String? error;
@override@JsonKey() final  DateTime? lastUpdated;

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsStateCopyWith<_AppSettingsState> get copyWith => __$AppSettingsStateCopyWithImpl<_AppSettingsState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppSettingsStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettingsState&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.notificationsEnabled, notificationsEnabled) || other.notificationsEnabled == notificationsEnabled)&&(identical(other.locationServicesEnabled, locationServicesEnabled) || other.locationServicesEnabled == locationServicesEnabled)&&(identical(other.analyticsEnabled, analyticsEnabled) || other.analyticsEnabled == analyticsEnabled)&&(identical(other.language, language) || other.language == language)&&(identical(other.biometricAuthEnabled, biometricAuthEnabled) || other.biometricAuthEnabled == biometricAuthEnabled)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,themeMode,notificationsEnabled,locationServicesEnabled,analyticsEnabled,language,biometricAuthEnabled,isLoading,error,lastUpdated);

@override
String toString() {
  return 'AppSettingsState(themeMode: $themeMode, notificationsEnabled: $notificationsEnabled, locationServicesEnabled: $locationServicesEnabled, analyticsEnabled: $analyticsEnabled, language: $language, biometricAuthEnabled: $biometricAuthEnabled, isLoading: $isLoading, error: $error, lastUpdated: $lastUpdated)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsStateCopyWith<$Res> implements $AppSettingsStateCopyWith<$Res> {
  factory _$AppSettingsStateCopyWith(_AppSettingsState value, $Res Function(_AppSettingsState) _then) = __$AppSettingsStateCopyWithImpl;
@override @useResult
$Res call({
 ThemeMode themeMode, bool notificationsEnabled, bool locationServicesEnabled, bool analyticsEnabled, String language, bool biometricAuthEnabled, bool isLoading, String? error, DateTime? lastUpdated
});




}
/// @nodoc
class __$AppSettingsStateCopyWithImpl<$Res>
    implements _$AppSettingsStateCopyWith<$Res> {
  __$AppSettingsStateCopyWithImpl(this._self, this._then);

  final _AppSettingsState _self;
  final $Res Function(_AppSettingsState) _then;

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? themeMode = null,Object? notificationsEnabled = null,Object? locationServicesEnabled = null,Object? analyticsEnabled = null,Object? language = null,Object? biometricAuthEnabled = null,Object? isLoading = null,Object? error = freezed,Object? lastUpdated = freezed,}) {
  return _then(_AppSettingsState(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,notificationsEnabled: null == notificationsEnabled ? _self.notificationsEnabled : notificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,locationServicesEnabled: null == locationServicesEnabled ? _self.locationServicesEnabled : locationServicesEnabled // ignore: cast_nullable_to_non_nullable
as bool,analyticsEnabled: null == analyticsEnabled ? _self.analyticsEnabled : analyticsEnabled // ignore: cast_nullable_to_non_nullable
as bool,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,biometricAuthEnabled: null == biometricAuthEnabled ? _self.biometricAuthEnabled : biometricAuthEnabled // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$AppSettingsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppSettingsEvent()';
}


}

/// @nodoc
class $AppSettingsEventCopyWith<$Res>  {
$AppSettingsEventCopyWith(AppSettingsEvent _, $Res Function(AppSettingsEvent) __);
}


/// Adds pattern-matching-related methods to [AppSettingsEvent].
extension AppSettingsEventPatterns on AppSettingsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UpdateThemeEvent value)?  updateTheme,TResult Function( ToggleNotificationsEvent value)?  toggleNotifications,TResult Function( ToggleLocationServicesEvent value)?  toggleLocationServices,TResult Function( ToggleAnalyticsEvent value)?  toggleAnalytics,TResult Function( UpdateLanguageEvent value)?  updateLanguage,TResult Function( ToggleBiometricAuthEvent value)?  toggleBiometricAuth,TResult Function( LoadSettingsEvent value)?  load,TResult Function( ResetSettingsEvent value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UpdateThemeEvent() when updateTheme != null:
return updateTheme(_that);case ToggleNotificationsEvent() when toggleNotifications != null:
return toggleNotifications(_that);case ToggleLocationServicesEvent() when toggleLocationServices != null:
return toggleLocationServices(_that);case ToggleAnalyticsEvent() when toggleAnalytics != null:
return toggleAnalytics(_that);case UpdateLanguageEvent() when updateLanguage != null:
return updateLanguage(_that);case ToggleBiometricAuthEvent() when toggleBiometricAuth != null:
return toggleBiometricAuth(_that);case LoadSettingsEvent() when load != null:
return load(_that);case ResetSettingsEvent() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UpdateThemeEvent value)  updateTheme,required TResult Function( ToggleNotificationsEvent value)  toggleNotifications,required TResult Function( ToggleLocationServicesEvent value)  toggleLocationServices,required TResult Function( ToggleAnalyticsEvent value)  toggleAnalytics,required TResult Function( UpdateLanguageEvent value)  updateLanguage,required TResult Function( ToggleBiometricAuthEvent value)  toggleBiometricAuth,required TResult Function( LoadSettingsEvent value)  load,required TResult Function( ResetSettingsEvent value)  reset,}){
final _that = this;
switch (_that) {
case UpdateThemeEvent():
return updateTheme(_that);case ToggleNotificationsEvent():
return toggleNotifications(_that);case ToggleLocationServicesEvent():
return toggleLocationServices(_that);case ToggleAnalyticsEvent():
return toggleAnalytics(_that);case UpdateLanguageEvent():
return updateLanguage(_that);case ToggleBiometricAuthEvent():
return toggleBiometricAuth(_that);case LoadSettingsEvent():
return load(_that);case ResetSettingsEvent():
return reset(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UpdateThemeEvent value)?  updateTheme,TResult? Function( ToggleNotificationsEvent value)?  toggleNotifications,TResult? Function( ToggleLocationServicesEvent value)?  toggleLocationServices,TResult? Function( ToggleAnalyticsEvent value)?  toggleAnalytics,TResult? Function( UpdateLanguageEvent value)?  updateLanguage,TResult? Function( ToggleBiometricAuthEvent value)?  toggleBiometricAuth,TResult? Function( LoadSettingsEvent value)?  load,TResult? Function( ResetSettingsEvent value)?  reset,}){
final _that = this;
switch (_that) {
case UpdateThemeEvent() when updateTheme != null:
return updateTheme(_that);case ToggleNotificationsEvent() when toggleNotifications != null:
return toggleNotifications(_that);case ToggleLocationServicesEvent() when toggleLocationServices != null:
return toggleLocationServices(_that);case ToggleAnalyticsEvent() when toggleAnalytics != null:
return toggleAnalytics(_that);case UpdateLanguageEvent() when updateLanguage != null:
return updateLanguage(_that);case ToggleBiometricAuthEvent() when toggleBiometricAuth != null:
return toggleBiometricAuth(_that);case LoadSettingsEvent() when load != null:
return load(_that);case ResetSettingsEvent() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ThemeMode themeMode)?  updateTheme,TResult Function( bool enabled)?  toggleNotifications,TResult Function( bool enabled)?  toggleLocationServices,TResult Function( bool enabled)?  toggleAnalytics,TResult Function( String language)?  updateLanguage,TResult Function( bool enabled)?  toggleBiometricAuth,TResult Function()?  load,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UpdateThemeEvent() when updateTheme != null:
return updateTheme(_that.themeMode);case ToggleNotificationsEvent() when toggleNotifications != null:
return toggleNotifications(_that.enabled);case ToggleLocationServicesEvent() when toggleLocationServices != null:
return toggleLocationServices(_that.enabled);case ToggleAnalyticsEvent() when toggleAnalytics != null:
return toggleAnalytics(_that.enabled);case UpdateLanguageEvent() when updateLanguage != null:
return updateLanguage(_that.language);case ToggleBiometricAuthEvent() when toggleBiometricAuth != null:
return toggleBiometricAuth(_that.enabled);case LoadSettingsEvent() when load != null:
return load();case ResetSettingsEvent() when reset != null:
return reset();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ThemeMode themeMode)  updateTheme,required TResult Function( bool enabled)  toggleNotifications,required TResult Function( bool enabled)  toggleLocationServices,required TResult Function( bool enabled)  toggleAnalytics,required TResult Function( String language)  updateLanguage,required TResult Function( bool enabled)  toggleBiometricAuth,required TResult Function()  load,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case UpdateThemeEvent():
return updateTheme(_that.themeMode);case ToggleNotificationsEvent():
return toggleNotifications(_that.enabled);case ToggleLocationServicesEvent():
return toggleLocationServices(_that.enabled);case ToggleAnalyticsEvent():
return toggleAnalytics(_that.enabled);case UpdateLanguageEvent():
return updateLanguage(_that.language);case ToggleBiometricAuthEvent():
return toggleBiometricAuth(_that.enabled);case LoadSettingsEvent():
return load();case ResetSettingsEvent():
return reset();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ThemeMode themeMode)?  updateTheme,TResult? Function( bool enabled)?  toggleNotifications,TResult? Function( bool enabled)?  toggleLocationServices,TResult? Function( bool enabled)?  toggleAnalytics,TResult? Function( String language)?  updateLanguage,TResult? Function( bool enabled)?  toggleBiometricAuth,TResult? Function()?  load,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case UpdateThemeEvent() when updateTheme != null:
return updateTheme(_that.themeMode);case ToggleNotificationsEvent() when toggleNotifications != null:
return toggleNotifications(_that.enabled);case ToggleLocationServicesEvent() when toggleLocationServices != null:
return toggleLocationServices(_that.enabled);case ToggleAnalyticsEvent() when toggleAnalytics != null:
return toggleAnalytics(_that.enabled);case UpdateLanguageEvent() when updateLanguage != null:
return updateLanguage(_that.language);case ToggleBiometricAuthEvent() when toggleBiometricAuth != null:
return toggleBiometricAuth(_that.enabled);case LoadSettingsEvent() when load != null:
return load();case ResetSettingsEvent() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class UpdateThemeEvent implements AppSettingsEvent {
  const UpdateThemeEvent({required this.themeMode});
  

 final  ThemeMode themeMode;

/// Create a copy of AppSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateThemeEventCopyWith<UpdateThemeEvent> get copyWith => _$UpdateThemeEventCopyWithImpl<UpdateThemeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateThemeEvent&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode));
}


@override
int get hashCode => Object.hash(runtimeType,themeMode);

@override
String toString() {
  return 'AppSettingsEvent.updateTheme(themeMode: $themeMode)';
}


}

/// @nodoc
abstract mixin class $UpdateThemeEventCopyWith<$Res> implements $AppSettingsEventCopyWith<$Res> {
  factory $UpdateThemeEventCopyWith(UpdateThemeEvent value, $Res Function(UpdateThemeEvent) _then) = _$UpdateThemeEventCopyWithImpl;
@useResult
$Res call({
 ThemeMode themeMode
});




}
/// @nodoc
class _$UpdateThemeEventCopyWithImpl<$Res>
    implements $UpdateThemeEventCopyWith<$Res> {
  _$UpdateThemeEventCopyWithImpl(this._self, this._then);

  final UpdateThemeEvent _self;
  final $Res Function(UpdateThemeEvent) _then;

/// Create a copy of AppSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? themeMode = null,}) {
  return _then(UpdateThemeEvent(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,
  ));
}


}

/// @nodoc


class ToggleNotificationsEvent implements AppSettingsEvent {
  const ToggleNotificationsEvent({required this.enabled});
  

 final  bool enabled;

/// Create a copy of AppSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleNotificationsEventCopyWith<ToggleNotificationsEvent> get copyWith => _$ToggleNotificationsEventCopyWithImpl<ToggleNotificationsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleNotificationsEvent&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'AppSettingsEvent.toggleNotifications(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $ToggleNotificationsEventCopyWith<$Res> implements $AppSettingsEventCopyWith<$Res> {
  factory $ToggleNotificationsEventCopyWith(ToggleNotificationsEvent value, $Res Function(ToggleNotificationsEvent) _then) = _$ToggleNotificationsEventCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$ToggleNotificationsEventCopyWithImpl<$Res>
    implements $ToggleNotificationsEventCopyWith<$Res> {
  _$ToggleNotificationsEventCopyWithImpl(this._self, this._then);

  final ToggleNotificationsEvent _self;
  final $Res Function(ToggleNotificationsEvent) _then;

/// Create a copy of AppSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(ToggleNotificationsEvent(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ToggleLocationServicesEvent implements AppSettingsEvent {
  const ToggleLocationServicesEvent({required this.enabled});
  

 final  bool enabled;

/// Create a copy of AppSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleLocationServicesEventCopyWith<ToggleLocationServicesEvent> get copyWith => _$ToggleLocationServicesEventCopyWithImpl<ToggleLocationServicesEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleLocationServicesEvent&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'AppSettingsEvent.toggleLocationServices(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $ToggleLocationServicesEventCopyWith<$Res> implements $AppSettingsEventCopyWith<$Res> {
  factory $ToggleLocationServicesEventCopyWith(ToggleLocationServicesEvent value, $Res Function(ToggleLocationServicesEvent) _then) = _$ToggleLocationServicesEventCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$ToggleLocationServicesEventCopyWithImpl<$Res>
    implements $ToggleLocationServicesEventCopyWith<$Res> {
  _$ToggleLocationServicesEventCopyWithImpl(this._self, this._then);

  final ToggleLocationServicesEvent _self;
  final $Res Function(ToggleLocationServicesEvent) _then;

/// Create a copy of AppSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(ToggleLocationServicesEvent(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ToggleAnalyticsEvent implements AppSettingsEvent {
  const ToggleAnalyticsEvent({required this.enabled});
  

 final  bool enabled;

/// Create a copy of AppSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleAnalyticsEventCopyWith<ToggleAnalyticsEvent> get copyWith => _$ToggleAnalyticsEventCopyWithImpl<ToggleAnalyticsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleAnalyticsEvent&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'AppSettingsEvent.toggleAnalytics(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $ToggleAnalyticsEventCopyWith<$Res> implements $AppSettingsEventCopyWith<$Res> {
  factory $ToggleAnalyticsEventCopyWith(ToggleAnalyticsEvent value, $Res Function(ToggleAnalyticsEvent) _then) = _$ToggleAnalyticsEventCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$ToggleAnalyticsEventCopyWithImpl<$Res>
    implements $ToggleAnalyticsEventCopyWith<$Res> {
  _$ToggleAnalyticsEventCopyWithImpl(this._self, this._then);

  final ToggleAnalyticsEvent _self;
  final $Res Function(ToggleAnalyticsEvent) _then;

/// Create a copy of AppSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(ToggleAnalyticsEvent(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class UpdateLanguageEvent implements AppSettingsEvent {
  const UpdateLanguageEvent({required this.language});
  

 final  String language;

/// Create a copy of AppSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateLanguageEventCopyWith<UpdateLanguageEvent> get copyWith => _$UpdateLanguageEventCopyWithImpl<UpdateLanguageEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateLanguageEvent&&(identical(other.language, language) || other.language == language));
}


@override
int get hashCode => Object.hash(runtimeType,language);

@override
String toString() {
  return 'AppSettingsEvent.updateLanguage(language: $language)';
}


}

/// @nodoc
abstract mixin class $UpdateLanguageEventCopyWith<$Res> implements $AppSettingsEventCopyWith<$Res> {
  factory $UpdateLanguageEventCopyWith(UpdateLanguageEvent value, $Res Function(UpdateLanguageEvent) _then) = _$UpdateLanguageEventCopyWithImpl;
@useResult
$Res call({
 String language
});




}
/// @nodoc
class _$UpdateLanguageEventCopyWithImpl<$Res>
    implements $UpdateLanguageEventCopyWith<$Res> {
  _$UpdateLanguageEventCopyWithImpl(this._self, this._then);

  final UpdateLanguageEvent _self;
  final $Res Function(UpdateLanguageEvent) _then;

/// Create a copy of AppSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? language = null,}) {
  return _then(UpdateLanguageEvent(
language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ToggleBiometricAuthEvent implements AppSettingsEvent {
  const ToggleBiometricAuthEvent({required this.enabled});
  

 final  bool enabled;

/// Create a copy of AppSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleBiometricAuthEventCopyWith<ToggleBiometricAuthEvent> get copyWith => _$ToggleBiometricAuthEventCopyWithImpl<ToggleBiometricAuthEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleBiometricAuthEvent&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'AppSettingsEvent.toggleBiometricAuth(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $ToggleBiometricAuthEventCopyWith<$Res> implements $AppSettingsEventCopyWith<$Res> {
  factory $ToggleBiometricAuthEventCopyWith(ToggleBiometricAuthEvent value, $Res Function(ToggleBiometricAuthEvent) _then) = _$ToggleBiometricAuthEventCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$ToggleBiometricAuthEventCopyWithImpl<$Res>
    implements $ToggleBiometricAuthEventCopyWith<$Res> {
  _$ToggleBiometricAuthEventCopyWithImpl(this._self, this._then);

  final ToggleBiometricAuthEvent _self;
  final $Res Function(ToggleBiometricAuthEvent) _then;

/// Create a copy of AppSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(ToggleBiometricAuthEvent(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class LoadSettingsEvent implements AppSettingsEvent {
  const LoadSettingsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadSettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppSettingsEvent.load()';
}


}




/// @nodoc


class ResetSettingsEvent implements AppSettingsEvent {
  const ResetSettingsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetSettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppSettingsEvent.reset()';
}


}




// dart format on
