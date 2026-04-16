import 'dart:async';
import 'dart:ui' as ui;
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart' as gl;
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mp;
import 'package:striide_flutter/core/core.dart'; // For openAppSettings
import 'package:striide_flutter/core/constants/painter.dart';
import 'package:striide_flutter/features/report/widgets/report_bottom_sheet.dart';
import 'package:striide_flutter/core/services/dynamic_report_visibility_service.dart';

// Global key to access the MapScreen state
final GlobalKey<_MapScreenState> mapScreenKey = GlobalKey<_MapScreenState>();

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen>
    with WidgetsBindingObserver, TickerProviderStateMixin {
  mp.MapboxMap? mapController;
  StreamSubscription? userPositionStream;
  bool _isMapInitialized = false;
  String? _locationError;
  gl.Position? _currentPosition; // Store current position
  bool _isDisposed = false;
  List<Map<String, dynamic>> _reports = [];

  // Animation controllers for popup effects
  late AnimationController _markerAnimationController;

  // Point annotation managers to handle different marker types
  mp.PointAnnotationManager? _reportAnnotationManager;
  mp.PointAnnotationManager? _poiAnnotationManager;

  // Map to store report IDs for marker tap handling
  final Map<String, String> _reportIdMap = {};

  // Map to store POI data for marker tap handling
  final Map<String, Map<String, dynamic>> _poiDataMap = {};

  // Debounce mechanism for marker taps
  Timer? _tapDebounceTimer;
  bool _isBottomSheetOpen = false;

  // Timer for periodic reports refresh
  Timer? _reportsRefreshTimer;

  // Zoom-based marker sizing
  List<mp.PointAnnotation> _reportAnnotations = [];
  Timer? _zoomUpdateTimer;
  double _lastIconSize = 0.8;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Initialize animation controllers
    _markerAnimationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _setupPositionTracking();
    // Load reports immediately when the widget initializes
    _loadReports();

    // Set up periodic refresh for reports
    _setupPeriodicReportsRefresh();
  }

  @override
  void dispose() {
    _isDisposed = true;
    WidgetsBinding.instance.removeObserver(this);
    userPositionStream?.cancel();
    userPositionStream = null;

    // Dispose timers
    _tapDebounceTimer?.cancel();
    _reportsRefreshTimer?.cancel();
    _zoomUpdateTimer?.cancel();

    // Dispose animation controllers
    _markerAnimationController.dispose();

    // Clean up map resources
    if (mapController != null) {
      try {
        mapController?.dispose();
        mapController = null;
      } catch (e) {
        AppLogger.error('Error disposing map controller: $e');
      }
    }

    super.dispose();
  }

  // Public method to refresh reports (can be called after a new report is submitted)
  Future<void> refreshReports() async {
    try {
      AppLogger.info('Refreshing reports - clearing existing markers');

      // Clear existing report markers before reloading
      if (_reportAnnotationManager != null) {
        await _reportAnnotationManager!.deleteAll();
        _reportIdMap.clear();
        _reportAnnotations.clear();
      }

      AppLogger.info('Loading fresh report data');
      await _loadReports();

      AppLogger.info('Reports refreshed successfully');
    } catch (e) {
      AppLogger.error('Error refreshing reports: $e');
    }
  }

  // Get visibility statistics for debugging/insights
  Future<Map<String, int>> getVisibilityStats() async {
    return await DynamicReportVisibilityService.getVisibilityStats();
  }

  // Setup periodic refresh for reports to get real-time updates
  void _setupPeriodicReportsRefresh() {
    // Refresh reports every 30 seconds to get new reports from friends (reduced frequency for better performance)
    _reportsRefreshTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      if (mounted && !_isDisposed) {
        AppLogger.info('Periodic refresh of reports for real-time updates');
        _refreshReportsOnly();
      }
    });
  }

  // Lightweight refresh that only reloads reports data without UI state changes
  Future<void> _refreshReportsOnly() async {
    try {
      AppLogger.info('Refreshing reports data silently...');

      // Get fresh reports data using dynamic visibility
      final freshReports =
          await DynamicReportVisibilityService.getVisibleReports();

      // Check if there are actually new reports
      if (freshReports.length != _reports.length) {
        AppLogger.info(
          'Found ${freshReports.length - _reports.length} new reports, updating map',
        );

        // Update the reports list
        setState(() {
          _reports = freshReports;
        });

        // Refresh markers if map is initialized
        if (_isMapInitialized &&
            mapController != null &&
            _reportAnnotationManager != null) {
          await _reportAnnotationManager!.deleteAll();
          _reportIdMap.clear();
          _reportAnnotations.clear();
          await _addReportMarkers();
        }
      } else {
        AppLogger.info('No new reports found during refresh');
      }
    } catch (e) {
      AppLogger.error('Failed to refresh reports: $e');
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Pause location updates when app goes to background to save battery
    if (state == AppLifecycleState.paused) {
      userPositionStream?.pause();
    } else if (state == AppLifecycleState.resumed) {
      // If there was a location error, re-attempt setup (user may have
      // just enabled location or granted permissions from Settings).
      if (_locationError != null) {
        _setupPositionTracking();
      } else {
        userPositionStream?.resume();
      }

      // Refresh reports when app comes back to foreground
      AppLogger.info('App resumed, refreshing reports for new content');
      _refreshReportsOnly();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isDisposed) {
      return const SizedBox.shrink();
    }

    return Scaffold(
      body: Stack(
        children: [
          // Wrap the map in a container to better manage resources
          RepaintBoundary(
            child: mp.MapWidget(
              onMapCreated: _onMapCreated,
              key: const ValueKey("mapbox_map"),
              onTapListener: _onMapTapped,
              onCameraChangeListener: _onCameraChanged,
            ),
          ),
          if (_locationError != null)
            Positioned(
              top: UIUtils.spacing32 + UIUtils.homeProfileButtonSize + UIUtils.spacing8,
              left: UIUtils.spacing16,
              right: UIUtils.spacing16,
              child: _buildLocationErrorBanner(_locationError!),
            ),
        ],
      ),
    );
  }

  Future<void> _onMapCreated(mp.MapboxMap mapboxMap) async {
    if (_isDisposed) return;

    setState(() {
      mapController = mapboxMap;
      _isMapInitialized = true;
    });

    try {
      // Use the utility to ensure consistent dark theme and settings
      await MapThemeUtils.initializeMapWithDarkTheme(mapController!);

      // Configure location component with purple theme color
      mapController?.location.updateSettings(
        mp.LocationComponentSettings(
          enabled: true,
          pulsingEnabled: true,
          showAccuracyRing: true,
          // Set the purple color for the location puck
          puckBearingEnabled: true,
          // ignore: deprecated_member_use
          pulsingColor: const Color(0xFF590bbe).value.toInt(),
          pulsingMaxRadius: 45.0,
          accuracyRingColor: const Color(0xFF590bbe).value.toInt(),
          accuracyRingBorderColor: Colors.white.value.toInt(),
        ),
      );

      // Set initial camera position (default to a central location)
      mapController?.setCamera(
        mp.CameraOptions(
          zoom: 10,
          center: mp.Point(
            coordinates: mp.Position(
              -122.4194,
              37.7749,
            ), // San Francisco default
          ),
        ),
      );

      // Add report markers after map is initialized
      if (_reports.isNotEmpty) {
        AppLogger.info(
          '🗺️ Map initialized, adding ${_reports.length} existing report markers...',
        );
        _addReportMarkers();
      } else {
        AppLogger.info(
          '🗺️ Map initialized, no reports loaded yet - will add markers when reports are loaded',
        );
      }
    } catch (e) {
      AppLogger.error('Error configuring map: $e');
    }
  }

  // Handle camera change events to scale markers with zoom
  void _onCameraChanged(mp.CameraChangedEventData event) {
    _zoomUpdateTimer?.cancel();
    _zoomUpdateTimer = Timer(const Duration(milliseconds: 200), () async {
      if (mapController == null || _isDisposed) return;
      final cameraState = await mapController!.getCameraState();
      final zoom = cameraState.zoom;
      final newSize = _calculateIconSize(zoom);
      if ((newSize - _lastIconSize).abs() > 0.02) {
        _lastIconSize = newSize;
        await _updateMarkerSizes(newSize);
      }
    });
  }

  double _calculateIconSize(double zoom) {
    const minZoom = 5.0;
    const maxZoom = 16.0;
    const minSize = 0.15;
    const maxSize = 0.8;
    final t = ((zoom - minZoom) / (maxZoom - minZoom)).clamp(0.0, 1.0);
    return minSize + t * (maxSize - minSize);
  }

  Future<void> _updateMarkerSizes(double iconSize) async {
    if (_reportAnnotationManager == null || _reportAnnotations.isEmpty) return;
    try {
      for (final annotation in List.of(_reportAnnotations)) {
        annotation.iconSize = iconSize;
        await _reportAnnotationManager!.update(annotation);
      }
    } catch (e) {
      AppLogger.error('Error updating marker sizes: $e');
    }
  }

  // Handle map tap events
  void _onMapTapped(mp.MapContentGestureContext context) {
    AppLogger.info(
      "Map tapped at: ${context.point.coordinates.lng}, ${context.point.coordinates.lat}",
    );

    // Check if user tapped near the current location puck
    if (_currentPosition != null) {
      _checkLocationPuckTap(context.point);
    }
  }

  // Check if the tap is near the current location puck
  void _checkLocationPuckTap(mp.Point tappedPoint) {
    if (_currentPosition == null || mapController == null) return;

    // Convert current position to screen coordinates
    mapController!
        .pixelForCoordinate(
          mp.Point(
            coordinates: mp.Position(
              _currentPosition!.longitude,
              _currentPosition!.latitude,
            ),
          ),
        )
        .then((screenPoint) {
          // Convert tapped point to screen coordinates
          mapController!.pixelForCoordinate(tappedPoint).then((
            tappedScreenPoint,
          ) {
            // Calculate distance between tap and location puck
            double distance = _calculateDistance(
              screenPoint.x,
              screenPoint.y,
              tappedScreenPoint.x,
              tappedScreenPoint.y,
            );

            // If tap is within 50 pixels of the location puck, navigate
            if (distance <= 50) {
              // Location puck tapped
              _navigateToLocationDetails();
            }
          });
        });
  }

  // Calculate distance between two screen points
  double _calculateDistance(double x1, double y1, double x2, double y2) {
    return ((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1)).abs();
  }

  // Navigate to location details page
  void _navigateToLocationDetails() {
    if (_currentPosition != null) {
      final position = mp.Position(
        _currentPosition!.longitude,
        _currentPosition!.latitude,
      );
      AppRouter.pushNamed(
        context,
        'report',
        queryParameters: {},
        extra: position,
      );
    }
  }

  /// Returns a user-friendly message with fix instructions for a location error.
  _LocationErrorInfo _locationErrorInfo(String rawError) {
    if (rawError.contains('services are disabled') ||
        rawError.contains('LOCATION_SERVICES_DISABLED') ||
        rawError.contains('Location services are disabled')) {
      return _LocationErrorInfo(
        message: 'Location is turned off on your device.',
        hint: 'Go to Settings > Location and turn it on to use the map.',
        canOpenSettings: true,
        openLocationSettings: true,
      );
    }
    if (rawError.contains('permanently denied') ||
        rawError.contains('deniedForever')) {
      return _LocationErrorInfo(
        message: 'Striide can\'t access your location.',
        hint: 'Open Settings > Apps > Striide > Permissions and allow Location.',
        canOpenSettings: true,
        openLocationSettings: false,
      );
    }
    if (rawError.contains('permission') || rawError.contains('denied')) {
      return _LocationErrorInfo(
        message: 'Location access was denied.',
        hint: 'Tap "Allow" to let Striide see your location on the map.',
        canOpenSettings: false,
        openLocationSettings: false,
      );
    }
    if (rawError.contains('Map not ready') || rawError == 'Map not ready') {
      return _LocationErrorInfo(
        message: 'The map is still loading…',
        hint: 'Please wait a moment and try again.',
        canOpenSettings: false,
        openLocationSettings: false,
      );
    }
    // Generic fallback (also handles 'location_stream_error', 'location_generic_error')
    return _LocationErrorInfo(
      message: 'Couldn\'t get your location.',
      hint: 'Make sure Location is enabled in your device settings and try again.',
      canOpenSettings: true,
      openLocationSettings: true,
    );
  }

  Widget _buildLocationErrorBanner(String rawError) {
    final info = _locationErrorInfo(rawError);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: UIUtils.spacing16,
        vertical: UIUtils.spacing12,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF3B2A4A),
        borderRadius: BorderRadius.circular(UIUtils.spacing12),
        border: Border.all(color: const Color(0xFFc084fc), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(Icons.location_off, color: Color(0xFFc084fc), size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  info.message,
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'Nunito',
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            info.hint,
            style: const TextStyle(
              color: Color(0xFFd4b8f0),
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
          ),
          if (info.canOpenSettings) ...[
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () async {
                if (info.openLocationSettings) {
                  await gl.Geolocator.openLocationSettings();
                } else {
                  await gl.Geolocator.openAppSettings();
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFc084fc),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  info.openLocationSettings ? 'Open Location Settings' : 'Open App Settings',
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'Nunito',
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _showLocationPermissionDialog({
    required bool deniedForever,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF3B2A4A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Location Access Needed',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(
            deniedForever
                ? 'Striide needs your location to show you the map and nearby reports.\n\nYou\'ve blocked location access. To fix this:\n1. Open your phone\'s Settings\n2. Go to Apps > Striide > Permissions\n3. Tap Location and select "Allow"'
                : 'Striide needs your location to show you the map and nearby reports. Please tap "Allow" when the permission prompt appears.',
            style: const TextStyle(
              color: Color(0xFFd4b8f0),
              fontFamily: 'Nunito',
            ),
          ),
          actions: [
            if (deniedForever)
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  gl.Geolocator.openAppSettings();
                },
                child: const Text(
                  'Open Settings',
                  style: TextStyle(
                    color: Color(0xFFc084fc),
                    fontFamily: 'Nunito',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              )
            else
              TextButton(
                onPressed: () async {
                  Navigator.of(context).pop();
                  await gl.Geolocator.requestPermission();
                  _setupPositionTracking();
                },
                child: const Text(
                  'Allow Location',
                  style: TextStyle(
                    color: Color(0xFFc084fc),
                    fontFamily: 'Nunito',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                'Not now',
                style: TextStyle(color: Colors.white54, fontFamily: 'Nunito'),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _setupPositionTracking() async {
    try {
      bool serviceEnabled = await gl.Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        // Show system location services dialog instead
        bool serviceRequested = await gl.Geolocator.openLocationSettings();
        if (!serviceRequested) {
          setState(() {
            _locationError = 'Location services are disabled.';
          });
        }
        return;
      }

      gl.LocationPermission permission = await gl.Geolocator.checkPermission();
      if (permission == gl.LocationPermission.denied) {
        // Show the native permission dialog directly
        permission = await gl.Geolocator.requestPermission();

        // If still denied after request, show our custom dialog
        if (permission == gl.LocationPermission.denied) {
          setState(() {
            _locationError = 'Location permissions are denied';
          });
          _showLocationPermissionDialog(deniedForever: false);
          return;
        }
      }

      if (permission == gl.LocationPermission.deniedForever) {
        setState(() {
          _locationError = 'Location permissions are permanently denied';
        });
        _showLocationPermissionDialog(deniedForever: true);
        return;
      }

      // Permission granted, continue with tracking
      // Clear any previous error
      setState(() {
        _locationError = null;
      });

      gl.LocationSettings locationSettings = const gl.LocationSettings(
        accuracy: gl.LocationAccuracy.high,
        distanceFilter: 10,
      );

      userPositionStream?.cancel();
      userPositionStream = gl.Geolocator.getPositionStream(
        locationSettings: locationSettings,
      ).listen(
        (gl.Position position) {
          // Store the current position
          setState(() {
            _currentPosition = position;
          });

          if (_isMapInitialized && mapController != null) {
            mapController?.setCamera(
              mp.CameraOptions(
                zoom: 15,
                center: mp.Point(
                  coordinates: mp.Position(
                    position.longitude,
                    position.latitude,
                  ), // Fixed: longitude first, then latitude
                ),
              ),
            );
          }
        },
        onError: (error) {
          setState(() {
            _locationError = 'location_stream_error';
          });
        },
      );
    } catch (error) {
      setState(() {
        _locationError = 'location_stream_error';
      });
    }
  }

  // Method to move camera to any coordinates
  Future<void> moveCameraToLocation(
    double latitude,
    double longitude, {
    double zoom = 15.0,
  }) async {
    if (!_isMapInitialized || mapController == null) {
      return;
    }

    try {
      mp.Point targetPoint = mp.Point(
        coordinates: mp.Position(longitude, latitude),
      );

      AppLogger.info('🎬 Moving camera to: $latitude, $longitude');
      await mapController?.flyTo(
        mp.CameraOptions(zoom: zoom, center: targetPoint),
        mp.MapAnimationOptions(duration: 1500),
      );
      AppLogger.info('✅ Camera moved successfully');
    } catch (error) {
      AppLogger.error('❌ Camera movement error: $error');
    }
  }

  // Move camera with UI padding to center location in visible area
  Future<void> moveCameraToLocationWithPadding(
    double latitude,
    double longitude, {
    double zoom = 15.0,
    double topPadding = 0,
    double bottomPadding = 0,
    double leftPadding = 0,
    double rightPadding = 0,
  }) async {
    if (!_isMapInitialized || mapController == null) {
      return;
    }

    try {
      mp.Point targetPoint = mp.Point(
        coordinates: mp.Position(longitude, latitude),
      );

      AppLogger.info('🎬 Moving camera with padding to: $latitude, $longitude');
      AppLogger.info(
        'Padding - top: $topPadding, bottom: $bottomPadding, left: $leftPadding, right: $rightPadding',
      );

      await mapController?.flyTo(
        mp.CameraOptions(
          zoom: zoom,
          center: targetPoint,
          padding: mp.MbxEdgeInsets(
            top: topPadding,
            bottom: bottomPadding,
            left: leftPadding,
            right: rightPadding,
          ),
        ),
        mp.MapAnimationOptions(duration: 1500),
      );
      AppLogger.info('✅ Camera moved with padding successfully');
    } catch (error) {
      AppLogger.error('❌ Camera movement with padding error: $error');
    }
  }

  Future<void> centerOnCurrentLocation() async {
    if (!_isMapInitialized || mapController == null) {
      AppLogger.warning(
        '❌ Map not ready: initialized=$_isMapInitialized, controller=${mapController != null}',
      );
      setState(() {
        _locationError = 'Map not ready';
      });
      _clearErrorAfterDelay();
      return;
    }

    try {
      AppLogger.info('📍 Getting current location...');

      // Check location services
      bool serviceEnabled = await gl.Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        // Try to open location settings first
        bool serviceRequested = await gl.Geolocator.openLocationSettings();
        if (!serviceRequested) {
          setState(() {
            _locationError = 'Location services are disabled.';
          });
          _clearErrorAfterDelay();
        }
        return;
      }

      gl.LocationPermission permission = await gl.Geolocator.checkPermission();
      if (permission == gl.LocationPermission.denied) {
        // Show the native permission dialog directly
        permission = await gl.Geolocator.requestPermission();

        // If still denied after request, then show our custom dialog
        if (permission == gl.LocationPermission.denied) {
          _showLocationPermissionDialog(deniedForever: false);
          setState(() {
            _locationError = 'Location permission required';
          });
          _clearErrorAfterDelay();
          return;
        }
      } else if (permission == gl.LocationPermission.deniedForever) {
        _showLocationPermissionDialog(deniedForever: true);
        setState(() {
          _locationError = 'Location permission required';
        });
        _clearErrorAfterDelay();
        return;
      }

      // Permission granted, continue with getting location
      AppLogger.info('✅ Getting precise location...');
      // Get current location
      gl.Position position = await gl.Geolocator.getCurrentPosition(
        locationSettings: const gl.LocationSettings(
          accuracy: gl.LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );

      // Update current position
      setState(() {
        _currentPosition = position;
      });

      AppLogger.info(
        '📍 Location found: ${position.latitude}, ${position.longitude}',
      );

      mp.Point currentLatLng = mp.Point(
        coordinates: mp.Position(position.longitude, position.latitude),
      );

      AppLogger.info('🎬 Moving camera to location...');
      // Use flyTo for smooth camera animation
      await mapController?.flyTo(
        mp.CameraOptions(zoom: 17.0, center: currentLatLng),
        mp.MapAnimationOptions(duration: 1500), // 1.5 second smooth animation
      );

      AppLogger.info('✅ Camera moved successfully');
      // Clear any error messages
      setState(() {
        _locationError = null;
      });
    } catch (error) {
      AppLogger.error('❌ Center location error: $error');
      setState(() {
        _locationError = 'location_generic_error';
      });
      _clearErrorAfterDelay();
    }
  }

  void _clearErrorAfterDelay() {
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _locationError = null;
        });
      }
    });
  }

  // Load reports visible to the current user using ReportVisibilityService
  Future<void> _loadReports() async {
    try {
      // Use DynamicReportVisibilityService to get reports visible to the user
      final visibleReports =
          await DynamicReportVisibilityService.getVisibleReports();

      setState(() {
        _reports = visibleReports;
      });

      // Add markers if map is already initialized
      if (_isMapInitialized && mapController != null) {
        await _addReportMarkers();
      }
    } catch (e) {
      AppLogger.error('Error loading reports: $e');
    }
  }

  // Convert custom paint to image data
  Future<Uint8List> _createCustomMarkerImage() async {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final size = Size(
      200,
      200 * 1.2758620689655173,
    ); // Using the aspect ratio from the custom painter

    final painter = ReportMarkerPainter();
    painter.paint(canvas, size);

    final picture = recorder.endRecording();
    final img = await picture.toImage(size.width.toInt(), size.height.toInt());
    final byteData = await img.toByteData(format: ui.ImageByteFormat.png);

    return byteData!.buffer.asUint8List();
  }

  // Add report markers to the map
  Future<void> _addReportMarkers() async {
    if (mapController == null || _reports.isEmpty) {
      AppLogger.warning(
        '⚠️ Cannot add markers: mapController=${mapController != null}, reports count=${_reports.length}',
      );
      return;
    }

    try {
      AppLogger.info('📍 Adding ${_reports.length} report markers to map...');

      // Determine initial icon size from current zoom level
      double initialIconSize = _lastIconSize;
      try {
        final cameraState = await mapController!.getCameraState();
        initialIconSize = _calculateIconSize(cameraState.zoom);
        _lastIconSize = initialIconSize;
      } catch (_) {}

      // Create custom marker image
      final customMarkerImage = await _createCustomMarkerImage();

      // Create point annotation manager for report markers
      _reportAnnotationManager =
          await mapController!.annotations.createPointAnnotationManager();

      int successCount = 0;
      int errorCount = 0;
      List<mp.PointAnnotation> createdAnnotations = [];

      for (int i = 0; i < _reports.length; i++) {
        final report = _reports[i];
        final coordinatesString = report['coordinates'] as String?;

        AppLogger.info(
          '📍 Processing report ${i + 1}/${_reports.length}: coordinates="$coordinatesString"',
        );

        if (coordinatesString == null || coordinatesString.isEmpty) {
          AppLogger.warning(
            '⚠️ Skipping report ${report['id']}: coordinates is null',
          );
          errorCount++;
          continue;
        }

        // Parse coordinates string (format: "lat, lng")
        final coords = coordinatesString.split(',');
        if (coords.length != 2) {
          AppLogger.warning(
            '⚠️ Skipping report ${report['id']}: invalid coordinates format - $coordinatesString',
          );
          errorCount++;
          continue;
        }

        try {
          final lat = double.parse(coords[0].trim());
          final lng = double.parse(coords[1].trim());

          AppLogger.info(
            '📍 Creating custom marker at coordinates: lat=$lat, lng=$lng',
          );

          // Create custom point markers for reports
          final pointAnnotationOptions = mp.PointAnnotationOptions(
            geometry: mp.Point(coordinates: mp.Position(lng, lat)),
            image: customMarkerImage,
            iconSize: initialIconSize,
            iconAnchor:
                mp.IconAnchor.BOTTOM, // Anchor at bottom like a location pin
          );

          // Create the annotation and store the report ID in a map
          final annotation = await _reportAnnotationManager!.create(
            pointAnnotationOptions,
          );
          createdAnnotations.add(annotation);
          _reportAnnotations.add(annotation);

          // Store report ID mapping for tap handling
          _reportIdMap[annotation.id] = report['id'].toString();

          successCount++;

          AppLogger.info(
            '✅ Added custom marker for report ${report['id']} at $lat, $lng',
          );
        } catch (e) {
          AppLogger.error(
            '❌ Error parsing coordinates for report ${report['id']}: $coordinatesString - Error: $e',
          );
          errorCount++;
        }
      }

      // Add tap listener to handle marker taps
      if (createdAnnotations.isNotEmpty) {
        // Add click listener for point annotations
        _reportAnnotationManager!.addOnPointAnnotationClickListener(
          _MarkerClickListener(onMarkerClick: _onMarkerTapped),
        );

        // Start marker popup animation
        _markerAnimationController.forward();
      }

      AppLogger.info(
        '🎯 Custom marker creation complete: $successCount successful, $errorCount failed',
      );
    } catch (e) {
      AppLogger.error('❌ Error adding report markers: $e');
      AppLogger.error('Error adding report markers: $e');
    }
  }

  // Handle report marker tap events
  void _onMarkerTapped(mp.PointAnnotation annotation) {
    AppLogger.info('🎯 Report marker tapped with ID: ${annotation.id}');

    // Prevent double taps and check if bottom sheet is already open
    if (_isBottomSheetOpen || _tapDebounceTimer?.isActive == true) {
      AppLogger.warning(
        '🚫 Ignoring tap - bottom sheet already open or debounce active',
      );
      return;
    }

    // Set debounce timer to prevent rapid successive taps
    _tapDebounceTimer = Timer(const Duration(milliseconds: 500), () {});

    // Add zoom out animation when marker is tapped
    _performMarkerZoomOutAnimation(annotation);

    // Trigger bounce animation
    _markerAnimationController.reset();
    _markerAnimationController.forward();

    // Check if this is a POI marker - disabled functionality
    final poiMarkerId = _reportIdMap['poi_${annotation.id}'];
    if (poiMarkerId != null) {
      // POI marker tap functionality disabled
      AppLogger.info('POI marker tapped but functionality is disabled');
      return;
    }

    // Find the report data using the stored mapping
    final reportId = _reportIdMap[annotation.id];
    if (reportId != null) {
      final report = _reports.firstWhere(
        (r) => r['id'].toString() == reportId,
        orElse: () => {},
      );

      if (report.isNotEmpty) {
        _showReportBottomSheet(report);
      }
    }
  }

  // Perform zoom out animation when marker is tapped
  Future<void> _performMarkerZoomOutAnimation(
    mp.PointAnnotation annotation,
  ) async {
    if (mapController == null) return;

    try {
      // Get the current camera state
      final currentCamera = await mapController!.getCameraState();
      final currentZoom = currentCamera.zoom;

      // Calculate new zoom level (zoom out)
      final newZoom = currentZoom - 2.0; // Zoom out by 2 levels

      // Get the marker's coordinates
      final markerGeometry = annotation.geometry;

      // Animate camera to zoom out from the marker
      await mapController!.flyTo(
        mp.CameraOptions(zoom: newZoom, center: markerGeometry),
        mp.MapAnimationOptions(
          duration: 800, // 800ms animation duration
        ),
      );

      AppLogger.info('✅ Zoom out animation completed');
    } catch (e) {
      AppLogger.error('❌ Error during zoom out animation: $e');
      AppLogger.error('Error during zoom out animation: $e');
    }
  }

  // Show bottom modal sheet with report details
  void _showReportBottomSheet(Map<String, dynamic> report) {
    _isBottomSheetOpen = true;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder:
          (context) => ReportBottomSheet(
            report: report,
            onReportUpdated: () {
              // Refresh the reports when a report is updated
              AppLogger.info(
                'Report updated callback received, refreshing map',
              );
              refreshReports();
            },
            onReportDeleted: () {
              // Refresh the reports when a report is deleted
              AppLogger.info(
                'Report deleted callback received, refreshing map',
              );
              refreshReports();
            },
          ),
    ).then((_) {
      // Reset flag when bottom sheet is closed
      _isBottomSheetOpen = false;
    });
  }

  // Show POI information bottom sheet
  void _showPOIBottomSheet(String annotationId, String poiMarkerId) {
    final poiData = _poiDataMap[annotationId];
    if (poiData == null) {
      AppLogger.warning('POI data not found for annotation: $annotationId');
      return;
    }

    _isBottomSheetOpen = true;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _POIBottomSheet(poiData: poiData),
    ).then((_) {
      // Reset flag when bottom sheet is closed
      _isBottomSheetOpen = false;
    });
  }

  // Handle POI marker tap events
  void _onPOIMarkerTapped(mp.PointAnnotation annotation) {
    AppLogger.info('🎯 POI marker tapped with ID: ${annotation.id}');

    // Prevent double taps and check if bottom sheet is already open
    if (_isBottomSheetOpen || _tapDebounceTimer?.isActive == true) {
      AppLogger.warning(
        '🚫 Ignoring POI tap - bottom sheet already open or debounce active',
      );
      return;
    }

    // Check if we have POI data for this marker
    final poiData = _poiDataMap[annotation.id];
    if (poiData == null) {
      AppLogger.warning('⚠️ No POI data found for marker: ${annotation.id}');
      return;
    }

    // Show POI details in bottom sheet
    _showPOIBottomSheet(annotation.id, annotation.id);
  }

  // POI Markers Management
  Future<void> addPOIMarkers(List<Map<String, dynamic>> poiMarkers) async {
    // Create POI annotation manager if it doesn't exist
    if (_poiAnnotationManager == null && mapController != null) {
      _poiAnnotationManager =
          await mapController!.annotations.createPointAnnotationManager();
      // Add click listener for POI annotations
      _poiAnnotationManager!.addOnPointAnnotationClickListener(
        _MarkerClickListener(onMarkerClick: _onPOIMarkerTapped),
      );
    }

    if (_poiAnnotationManager == null) {
      AppLogger.warning('POI annotation manager not initialized');
      return;
    }

    try {
      // Clear existing POI markers (we'll reuse the same annotation manager)
      await clearPOIMarkers();

      // Add new POI markers
      for (final marker in poiMarkers) {
        await _createPOIMarker(marker);
      }

      AppLogger.info('Added ${poiMarkers.length} POI markers to map');
    } catch (e) {
      AppLogger.error('Error adding POI markers: $e');
    }
  }

  Future<void> clearPOIMarkers() async {
    if (_poiAnnotationManager == null) return;

    try {
      // Clear only POI markers, not report markers
      await _poiAnnotationManager!.deleteAll();
      _poiDataMap.clear();
      AppLogger.info('Cleared POI markers only');
    } catch (e) {
      AppLogger.error('Error clearing POI markers: $e');
    }
  }

  Future<void> _createPOIMarker(Map<String, dynamic> markerData) async {
    try {
      final lat = markerData['latitude'] as double;
      final lng = markerData['longitude'] as double;
      final title = markerData['title'] as String;
      final category = markerData['category'] as String;

      // Create POI marker with red background and icon
      final poiIcon = await _createPOIIcon(category);

      final poiMarker = mp.PointAnnotationOptions(
        geometry: mp.Point(coordinates: mp.Position(lng, lat)),
        image: poiIcon,
      );

      final annotation = await _poiAnnotationManager!.create(poiMarker);

      // Store complete POI data for bottom sheet display
      _poiDataMap[annotation.id] = markerData;

      AppLogger.info('Created POI marker for $title at $lat, $lng');
    } catch (e) {
      AppLogger.error('Error creating POI marker: $e');
    }
  }

  Future<Uint8List> _createPOIIcon(String category) async {
    const targetWidth = 70; // desired width
    const targetHeight = 70; // desired height

    try {
      // Load the poi.png image from assets
      final byteData = await rootBundle.load('assets/icons/poi.png');

      // Decode and resize using Flutter's image codec
      final codec = await ui.instantiateImageCodec(
        byteData.buffer.asUint8List(),
        targetWidth: targetWidth,
        targetHeight: targetHeight,
      );
      final frame = await codec.getNextFrame();
      final resizedByteData = await frame.image.toByteData(
        format: ui.ImageByteFormat.png,
      );

      return resizedByteData!.buffer.asUint8List();
    } catch (e) {
      AppLogger.error(
        'Error loading poi marker icon, falling back to generated icon: $e',
      );

      // Fallback to a simple generated icon if poi.png is not available
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      final size = const Size(10, 10);

      // Draw red circle background
      final backgroundPaint =
          Paint()
            ..color = Colors.red
            ..style = PaintingStyle.fill;

      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2),
        size.width / 2,
        backgroundPaint,
      );

      // Draw white border
      final borderPaint =
          Paint()
            ..color = Colors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2;

      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2),
        size.width / 2 - 1,
        borderPaint,
      );

      final picture = recorder.endRecording();
      final img = await picture.toImage(
        size.width.toInt(),
        size.height.toInt(),
      );
      final byteData = await img.toByteData(format: ui.ImageByteFormat.png);
      return byteData!.buffer.asUint8List();
    }
  }

  Future<void> fitBounds(
    double minLat,
    double minLng,
    double maxLat,
    double maxLng, {
    double padding = 50.0,
  }) async {
    if (mapController == null) return;

    try {
      // Calculate center and zoom to fit bounds
      final centerLat = (minLat + maxLat) / 2;
      final centerLng = (minLng + maxLng) / 2;
      final zoom = _calculateZoomForBounds(minLat, minLng, maxLat, maxLng);

      await mapController!.easeTo(
        mp.CameraOptions(
          center: mp.Point(coordinates: mp.Position(centerLng, centerLat)),
          zoom: zoom,
        ),
        mp.MapAnimationOptions(duration: 1000),
      );
    } catch (e) {
      AppLogger.error('Error fitting bounds: $e');
    }
  }

  double _calculateZoomForBounds(
    double minLat,
    double minLng,
    double maxLat,
    double maxLng,
  ) {
    final latDiff = maxLat - minLat;
    final lngDiff = maxLng - minLng;
    final maxDiff = math.max(latDiff, lngDiff);

    if (maxDiff > 0.1) return 10.0;
    if (maxDiff > 0.05) return 12.0;
    if (maxDiff > 0.01) return 14.0;
    return 16.0;
  }
}

class _MarkerClickListener extends mp.OnPointAnnotationClickListener {
  _MarkerClickListener({required this.onMarkerClick});

  final void Function(mp.PointAnnotation annotation) onMarkerClick;

  @override
  void onPointAnnotationClick(mp.PointAnnotation annotation) {
    onMarkerClick(annotation);
  }
}

/// POI Information Bottom Sheet
class _POIBottomSheet extends StatelessWidget {
  final Map<String, dynamic> poiData;

  const _POIBottomSheet({required this.poiData});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final name = poiData['name'] ?? poiData['title'] ?? 'Unknown Place';
    final address = poiData['address'] ?? poiData['displayText'] ?? '';
    final category = poiData['category'] ?? poiData['poi_category'] ?? '';
    final distance = poiData['distanceKm'] as double?;

    return Container(
      margin: EdgeInsets.all(UIUtils.spacing16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: EdgeInsets.only(top: UIUtils.spacing12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: colorScheme.onSurfaceVariant.withOpacity(0.4),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(UIUtils.spacing24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with icon and name
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        _getPOIIcon(category),
                        color: colorScheme.primary,
                        size: 24,
                      ),
                    ),
                    UIUtils.horizontalSpace16,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurface,
                              fontFamily: 'Inter',
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (category.isNotEmpty) ...[
                            UIUtils.verticalSpace4,
                            Text(
                              category.toUpperCase(),
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),

                UIUtils.verticalSpace20,

                // Address
                if (address.isNotEmpty) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 20,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      UIUtils.horizontalSpace8,
                      Expanded(
                        child: Text(
                          address,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ),
                    ],
                  ),
                  UIUtils.verticalSpace16,
                ],

                // Distance
                if (distance != null) ...[
                  Row(
                    children: [
                      Icon(
                        Icons.directions_outlined,
                        size: 20,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      UIUtils.horizontalSpace8,
                      Text(
                        '${distance.toStringAsFixed(1)} km away',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ],
                  ),
                  UIUtils.verticalSpace20,
                ],

                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // TODO: Open in maps app
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.directions, size: 18),
                        label: const Text('Directions'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorScheme.primary,
                          foregroundColor: colorScheme.onPrimary,
                          padding: EdgeInsets.symmetric(
                            vertical: UIUtils.spacing12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    UIUtils.horizontalSpace12,
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // TODO: Add to favorites or share
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.share_outlined, size: 18),
                        label: const Text('Share'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: colorScheme.primary,
                          padding: EdgeInsets.symmetric(
                            vertical: UIUtils.spacing12,
                          ),
                          side: BorderSide(color: colorScheme.outline),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getPOIIcon(String category) {
    switch (category.toLowerCase()) {
      case 'restaurant':
      case 'food':
        return Icons.restaurant;
      case 'gas':
      case 'fuel':
        return Icons.local_gas_station;
      case 'park':
        return Icons.park;
      case 'shopping':
      case 'mall':
        return Icons.shopping_bag;
      case 'hotel':
        return Icons.hotel;
      case 'hospital':
        return Icons.local_hospital;
      case 'coffee':
        return Icons.coffee;
      case 'bank':
        return Icons.account_balance;
      default:
        return Icons.location_on;
    }
  }
}

class _LocationErrorInfo {
  final String message;
  final String hint;
  final bool canOpenSettings;
  final bool openLocationSettings;

  const _LocationErrorInfo({
    required this.message,
    required this.hint,
    required this.canOpenSettings,
    required this.openLocationSettings,
  });
}

// Example destination page
