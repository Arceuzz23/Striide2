import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geolocator/geolocator.dart' as gl;
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mp;

part 'location_state.freezed.dart';
part 'location_state.g.dart';

@freezed
abstract class LocationState with _$LocationState {
  const factory LocationState({
    @JsonKey(includeFromJson: false, includeToJson: false) @Default(null) gl.Position? currentPosition,
    @JsonKey(includeFromJson: false, includeToJson: false) @Default(null) mp.Position? mapPosition,
    @Default(null) String? currentAddress,
    @Default(false) bool isLoading,
    @Default(false) bool hasPermission,
    @Default(false) bool isLocationServiceEnabled,
    @Default(null) String? error,
    @Default(null) DateTime? lastUpdated,
  }) = _LocationState;

  factory LocationState.fromJson(Map<String, dynamic> json) =>
      _$LocationStateFromJson(json);
}

@freezed
class LocationEvent with _$LocationEvent {
  const factory LocationEvent.getCurrentLocation() = GetCurrentLocationEvent;

  const factory LocationEvent.updateMapPosition({
    required mp.Position position,
  }) = UpdateMapPositionEvent;

  const factory LocationEvent.geocodeAddress({
    required double latitude,
    required double longitude,
  }) = GeocodeAddressEvent;

  const factory LocationEvent.requestPermission() = RequestPermissionEvent;

  const factory LocationEvent.checkServiceStatus() = CheckServiceStatusEvent;
}
