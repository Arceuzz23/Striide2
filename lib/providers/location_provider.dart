import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:geolocator/geolocator.dart' as gl;
import 'package:geocoding/geocoding.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mp;
import '../core/utils/logger.dart';
import '../models/state/location_state.dart';

part 'location_provider.g.dart';

@riverpod
class LocationNotifier extends _$LocationNotifier {
  @override
  Future<LocationState> build() async {
    // Initialize location state
    return await _initializeLocation();
  }

  /// Initialize location with permission check
  Future<LocationState> _initializeLocation() async {
    try {
      AppLogger.info('Initializing location services');

      // Check if location services are enabled
      bool serviceEnabled = await gl.Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        AppLogger.warning('Location services are disabled');
        return const LocationState(
          isLocationServiceEnabled: false,
          error: 'Location services are disabled',
        );
      }

      // Check location permission
      gl.LocationPermission permission = await gl.Geolocator.checkPermission();
      if (permission == gl.LocationPermission.denied) {
        AppLogger.info('Location permission denied, requesting...');
        permission = await gl.Geolocator.requestPermission();
        if (permission == gl.LocationPermission.denied) {
          AppLogger.warning('Location permission denied by user');
          return const LocationState(
            isLocationServiceEnabled: true,
            hasPermission: false,
            error: 'Location permission denied',
          );
        }
      }

      if (permission == gl.LocationPermission.deniedForever) {
        AppLogger.error('Location permission denied forever');
        return const LocationState(
          isLocationServiceEnabled: true,
          hasPermission: false,
          error: 'Location permission denied forever',
        );
      }

      AppLogger.success('Location services initialized successfully');

      return const LocationState(
        isLocationServiceEnabled: true,
        hasPermission: true,
      );
    } catch (error) {
      AppLogger.error('Location initialization failed: $error');
      return LocationState(error: error.toString());
    }
  }

  /// Get current location
  Future<void> getCurrentLocation() async {
    final currentState = state.whenOrNull(data: (v) => v) ?? const LocationState();
    state = AsyncValue.data(
      currentState.copyWith(isLoading: true, error: null),
    );

    try {
      if (!currentState.hasPermission) {
        await _initializeLocation();
        return;
      }

      AppLogger.info('Getting current location');

      final position = await gl.Geolocator.getCurrentPosition(
        desiredAccuracy: gl.LocationAccuracy.high,
        timeLimit: const Duration(seconds: 15),
      );

      AppLogger.success('Current location obtained');

      // Get address from coordinates
      String? address;
      try {
        final placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );

        if (placemarks.isNotEmpty) {
          final placemark = placemarks.first;
          address = _formatAddress(placemark);
        }
      } catch (e) {
        AppLogger.warning('Failed to get address from coordinates: $e');
      }

      state = AsyncValue.data(
        currentState.copyWith(
          currentPosition: position,
          currentAddress: address,
          isLoading: false,
          lastUpdated: DateTime.now(),
        ),
      );
    } catch (error) {
      AppLogger.error('Get current location failed: $error');

      state = AsyncValue.data(
        currentState.copyWith(isLoading: false, error: error.toString()),
      );
    }
  }

  /// Update map position
  void updateMapPosition(mp.Position position) {
    final currentState = state.whenOrNull(data: (v) => v) ?? const LocationState();
    state = AsyncValue.data(currentState.copyWith(mapPosition: position));
  }

  /// Geocode address from coordinates
  Future<void> geocodeAddress(double latitude, double longitude) async {
    try {
      AppLogger.info(
        'Geocoding address for coordinates: $latitude, $longitude',
      );

      final placemarks = await placemarkFromCoordinates(latitude, longitude);

      if (placemarks.isNotEmpty) {
        final address = _formatAddress(placemarks.first);

        final currentState = state.whenOrNull(data: (v) => v) ?? const LocationState();
        state = AsyncValue.data(currentState.copyWith(currentAddress: address));

        AppLogger.success('Address geocoded successfully: $address');
      } else {
        AppLogger.warning('No address found for coordinates');
      }
    } catch (error) {
      AppLogger.error('Geocoding failed: $error');

      final currentState = state.whenOrNull(data: (v) => v) ?? const LocationState();
      state = AsyncValue.data(
        currentState.copyWith(
          error: 'Failed to get address: ${error.toString()}',
        ),
      );
    }
  }

  /// Request location permission
  Future<void> requestPermission() async {
    try {
      AppLogger.info('Requesting location permission');

      final permission = await gl.Geolocator.requestPermission();

      final currentState = state.whenOrNull(data: (v) => v) ?? const LocationState();

      if (permission == gl.LocationPermission.denied ||
          permission == gl.LocationPermission.deniedForever) {
        state = AsyncValue.data(
          currentState.copyWith(
            hasPermission: false,
            error: 'Location permission denied',
          ),
        );
      } else {
        state = AsyncValue.data(
          currentState.copyWith(hasPermission: true, error: null),
        );

        AppLogger.success('Location permission granted');
      }
    } catch (error) {
      AppLogger.error('Request permission failed: $error');

      final currentState = state.whenOrNull(data: (v) => v) ?? const LocationState();
      state = AsyncValue.data(currentState.copyWith(error: error.toString()));
    }
  }

  /// Check location service status
  Future<void> checkServiceStatus() async {
    try {
      final isEnabled = await gl.Geolocator.isLocationServiceEnabled();

      final currentState = state.whenOrNull(data: (v) => v) ?? const LocationState();
      state = AsyncValue.data(
        currentState.copyWith(
          isLocationServiceEnabled: isEnabled,
          error: isEnabled ? null : 'Location services are disabled',
        ),
      );
    } catch (error) {
      AppLogger.error('Check service status failed: $error');

      final currentState = state.whenOrNull(data: (v) => v) ?? const LocationState();
      state = AsyncValue.data(currentState.copyWith(error: error.toString()));
    }
  }

  /// Format address from placemark
  String _formatAddress(Placemark placemark) {
    final components = <String>[];

    if (placemark.street?.isNotEmpty == true) {
      components.add(placemark.street!);
    }
    if (placemark.locality?.isNotEmpty == true) {
      components.add(placemark.locality!);
    }
    if (placemark.administrativeArea?.isNotEmpty == true) {
      components.add(placemark.administrativeArea!);
    }
    if (placemark.country?.isNotEmpty == true) {
      components.add(placemark.country!);
    }

    return components.isNotEmpty ? components.join(', ') : 'Unknown location';
  }

  /// Clear error state
  void clearError() {
    final currentState = state.whenOrNull(data: (v) => v);
    if (currentState != null) {
      state = AsyncValue.data(currentState.copyWith(error: null));
    }
  }
}

// Helper providers for easier access
@riverpod
gl.Position? currentPosition(Ref ref) {
  final locationState = ref.watch(locationProvider);
  return locationState.whenOrNull(data: (state) => state.currentPosition);
}

@riverpod
mp.Position? currentMapPosition(Ref ref) {
  final locationState = ref.watch(locationProvider);
  return locationState.whenOrNull(data: (state) => state.mapPosition);
}

@riverpod
String? currentAddress(Ref ref) {
  final locationState = ref.watch(locationProvider);
  return locationState.whenOrNull(data: (state) => state.currentAddress);
}

@riverpod
bool hasLocationPermission(Ref ref) {
  final locationState = ref.watch(locationProvider);
  return locationState.whenOrNull(data: (state) => state.hasPermission) ??
      false;
}

@riverpod
bool isLocationLoading(Ref ref) {
  final locationState = ref.watch(locationProvider);
  return locationState.whenOrNull(data: (state) => state.isLoading) ?? false;
}
