import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mp;
import 'package:striide_flutter/core/theme/report_theme.dart';
import 'package:striide_flutter/core/constants/painter.dart';
import 'package:geolocator/geolocator.dart' as gl;
import 'package:geocoding/geocoding.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:striide_flutter/core/widgets/place_search_delegate.dart';
import 'package:striide_flutter/core/models/place_suggestion.dart';

class MapLocationPicker extends StatefulWidget {
  final mp.Position? initialPosition;

  const MapLocationPicker({super.key, this.initialPosition});

  @override
  State<MapLocationPicker> createState() => _MapLocationPickerState();
}

class _MapLocationPickerState extends State<MapLocationPicker> {
  mp.MapboxMap? mapController;
  mp.Position? _selectedPosition;
  mp.PointAnnotationManager? _annotationManager;
  mp.PointAnnotation? _selectedMarker;
  String _selectedAddress = 'Tap on the map to select a location';
  bool _isLoadingAddress = false;
  bool _isGettingLocation = false;
  
  // Search history
  final List<PlaceSuggestion> _searchHistory = [];



  @override
  void initState() {
    super.initState();
    _selectedPosition = widget.initialPosition;
    if (_selectedPosition != null) {
      _getAddressFromCoordinates(_selectedPosition!);
    }


  }

  @override
  void dispose() {
    super.dispose();
  }

  // Search functionality
  Future<void> _openSearch() async {
    // Get current user location
    gl.Position? userLocation;
    try {
      bool hasPermission = await gl.Geolocator.isLocationServiceEnabled();
      if (hasPermission) {
        gl.LocationPermission permission = await gl.Geolocator.checkPermission();
        if (permission == gl.LocationPermission.whileInUse ||
            permission == gl.LocationPermission.always) {
          userLocation = await gl.Geolocator.getCurrentPosition(
            desiredAccuracy: gl.LocationAccuracy.medium,
            timeLimit: const Duration(seconds: 5),
          ).timeout(const Duration(seconds: 5));
        }
      }
    } catch (e) {
      AppLogger.info('Could not get user location for search: $e');
    }

    if (userLocation == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Location access required for search',
            style: TextStyle(fontFamily: 'Inter'),
          ),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 3),
        ),
      );
      return;
    }

    // Launch the search page
    final result = await Navigator.of(context).push<PlaceSuggestion?>(
      MaterialPageRoute(
        builder: (_) => PlaceSearchPage(
          userLat: userLocation!.latitude,
          userLng: userLocation.longitude,
          history: List.unmodifiable(_searchHistory),
        ),
      ),
    );

    if (result != null) {
      // Add to search history
      setState(() {
        _searchHistory.removeWhere((item) => 
          item.title == result.title && 
          item.lat == result.lat && 
          item.lng == result.lng
        );
        _searchHistory.insert(0, result);
        if (_searchHistory.length > 10) {
          _searchHistory.removeLast();
        }
      });

      // Update selected position
      final position = mp.Position(result.lng, result.lat);

      // Update the selected position state
      setState(() {
        _selectedPosition = position;
      });
      
      // Add marker at the selected position
      await _updateMarkerPosition(position);

      // Move map to the selected location
      if (mapController != null) {
        await mapController!.flyTo(
          mp.CameraOptions(zoom: 15.0, center: mp.Point(coordinates: position)),
          mp.MapAnimationOptions(duration: 1000),
        );
      }

      AppLogger.info('Selected place: ${result.title} at (${result.lat}, ${result.lng})');
    }
  }



  Future<void> _onMapCreated(mp.MapboxMap mapboxMap) async {
    mapController = mapboxMap;

    try {
      // Use the utility to ensure consistent dark theme and settings
      await MapThemeUtils.initializeMapWithDarkTheme(mapController!);

      // Set initial camera position
      if (_selectedPosition != null) {
        await mapController!.setCamera(
          mp.CameraOptions(
            zoom: 15,
            center: mp.Point(coordinates: _selectedPosition!),
          ),
        );
      } else {
        // Default to a reasonable location if no initial position
        await mapController!.setCamera(
          mp.CameraOptions(
            zoom: 10,
            center: mp.Point(coordinates: mp.Position(-74.0060, 40.7128)),
          ),
        );
      }

      // Add a small delay to ensure style is fully loaded
      await Future.delayed(const Duration(milliseconds: 500));

      // Create annotation manager for the marker
      _annotationManager =
          await mapController!.annotations.createPointAnnotationManager();

      // Add initial marker if position is provided
      if (_selectedPosition != null) {
        await _addMarker(_selectedPosition!);

        // Retry marker creation if it failed (sometimes needed for timing)
        await Future.delayed(const Duration(milliseconds: 100));
        if (_selectedMarker == null && _selectedPosition != null) {
          AppLogger.warning('Retrying marker creation...');
          await _addMarker(_selectedPosition!);
        }
      }
    } catch (e) {
      AppLogger.error('Error configuring map: $e');
    }
  }

  Future<void> _onMapTapped(mp.MapContentGestureContext context) async {
    final position = context.point.coordinates;
    await _updateMarkerPosition(position);
  }

  // Create the same marker as used in the report screen
  Future<Uint8List> _createMarkerImage() async {
    try {
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      final size = Size(
        80,
        80 * 1.2758620689655173,
      ); // Smaller size for better UX

      final painter = ReportMarkerPainter();
      painter.paint(canvas, size);

      final picture = recorder.endRecording();
      final img = await picture.toImage(
        size.width.toInt(),
        size.height.toInt(),
      );
      final byteData = await img.toByteData(format: ui.ImageByteFormat.png);

      if (byteData == null) {
        throw Exception('Failed to create marker image');
      }

      AppLogger.info(
        'Successfully created marker image: ${size.width}x${size.height}',
      );
      return byteData.buffer.asUint8List();
    } catch (e) {
      AppLogger.error('Error creating marker image: $e');
      // Fallback: create a simple colored circle marker
      return _createFallbackMarkerImage();
    }
  }

  // Fallback marker if custom painter fails
  Future<Uint8List> _createFallbackMarkerImage() async {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final size = Size(40, 40);

    final paint =
        Paint()
          ..color = const Color(0xFF590bbe)
          ..style = PaintingStyle.fill;

    final strokePaint =
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3;

    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width / 2 - 2,
      paint,
    );
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width / 2 - 2,
      strokePaint,
    );

    final picture = recorder.endRecording();
    final img = await picture.toImage(size.width.toInt(), size.height.toInt());
    final byteData = await img.toByteData(format: ui.ImageByteFormat.png);

    return byteData!.buffer.asUint8List();
  }

  Future<void> _addMarker(mp.Position position) async {
    if (_annotationManager == null) {
      AppLogger.warning('Annotation manager is null, cannot add marker');
      return;
    }

    try {
      // Remove existing marker if any
      if (_selectedMarker != null) {
        await _annotationManager!.delete(_selectedMarker!);
        _selectedMarker = null;
      }

      // Create marker with the same icon as report screen
      final markerImage = await _createMarkerImage();
      AppLogger.info('Created marker image with ${markerImage.length} bytes');

      final markerOptions = mp.PointAnnotationOptions(
        geometry: mp.Point(coordinates: position),
        image: markerImage,
        iconSize: 1.2, // Slightly larger for better visibility
        iconAnchor: mp.IconAnchor.BOTTOM,
      );

      _selectedMarker = await _annotationManager!.create(markerOptions);
      AppLogger.info(
        'Added marker at position: ${position.lng}, ${position.lat}',
      );
    } catch (e) {
      AppLogger.error('Error adding marker: $e');
      AppLogger.info('Position: ${position.lng}, ${position.lat}');
    }
  }

  Future<void> _updateMarkerPosition(mp.Position position) async {
    setState(() {
      _selectedPosition = position;
      _isLoadingAddress = true;
      _selectedAddress = 'Loading address...';
    });

    // Add marker at new position
    await _addMarker(position);

    // Get address for the new position
    await _getAddressFromCoordinates(position);
  }

  Future<void> _getAddressFromCoordinates(mp.Position position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.lat.toDouble(),
        position.lng.toDouble(),
      );

      if (placemarks.isNotEmpty && mounted) {
        final placemark = placemarks.first;
        String address = '';

        if (placemark.street != null && placemark.street!.isNotEmpty) {
          address += placemark.street!;
        }
        if (placemark.locality != null && placemark.locality!.isNotEmpty) {
          if (address.isNotEmpty) address += ', ';
          address += placemark.locality!;
        }
        if (placemark.administrativeArea != null &&
            placemark.administrativeArea!.isNotEmpty) {
          if (address.isNotEmpty) address += ', ';
          address += placemark.administrativeArea!;
        }
        if (placemark.postalCode != null && placemark.postalCode!.isNotEmpty) {
          if (address.isNotEmpty) address += '-';
          address += placemark.postalCode!;
        }

        setState(() {
          _selectedAddress = address.isNotEmpty ? address : 'Unknown address';
          _isLoadingAddress = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _selectedAddress = 'Unable to load address';
          _isLoadingAddress = false;
        });
      }
      AppLogger.error('Error getting address: $e');
    }
  }

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isGettingLocation = true;
    });

    try {
      // Check location services and permissions
      bool serviceEnabled = await gl.Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _showLocationError(
          'Location services are disabled. Please enable them.',
        );
        return;
      }

      gl.LocationPermission permission = await gl.Geolocator.checkPermission();
      if (permission == gl.LocationPermission.denied) {
        permission = await gl.Geolocator.requestPermission();
        if (permission == gl.LocationPermission.denied) {
          _showLocationError('Location permission is required');
          return;
        }
      }

      if (permission == gl.LocationPermission.deniedForever) {
        _showLocationError(
          'Location permission is permanently denied. Please enable in settings.',
        );
        return;
      }

      // Get current position
      gl.Position position = await gl.Geolocator.getCurrentPosition(
        locationSettings: const gl.LocationSettings(
          accuracy: gl.LocationAccuracy.high,
          timeLimit: Duration(seconds: 30),
        ),
      );

      // Convert to mapbox position
      final mapPosition = mp.Position(position.longitude, position.latitude);

      // Update map and marker
      if (mapController != null) {
        await mapController!.flyTo(
          mp.CameraOptions(
            zoom: 15.0,
            center: mp.Point(coordinates: mapPosition),
          ),
          mp.MapAnimationOptions(duration: 1000),
        );

        // Update marker position
        await _updateMarkerPosition(mapPosition);
      }
    } catch (error) {
      _showLocationError('Failed to get current location: $error');
    } finally {
      setState(() {
        _isGettingLocation = false;
      });
    }
  }

  void _showLocationError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(fontFamily: AppTheme.bodyFontFamily),
        ),
        backgroundColor: Colors.red,
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Scaffold(
      backgroundColor: ReportTheme.bottomSheetBackground,
      resizeToAvoidBottomInset: false, // Prevent automatic resize
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomBackButton(
                    onPressed: () => Navigator.of(context).pop(),
                    backgroundColor: Colors.white.withOpacity(0.1),
                    borderRadius: 100 * UIUtils.widthMultiplier,
                    iconSize: 18 * UIUtils.widthMultiplier,
                    padding: EdgeInsets.zero,
                  ),
                  Text(
                    'Pick Location',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: UIUtils.responsiveFontSize(20),
                      fontFamily: AppTheme.primaryFontFamily,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Container(
                    height: UIUtils.spacing32 + UIUtils.spacing4, // ~35
                    width: UIUtils.spacing32 + UIUtils.spacing4, // ~35
                    decoration: BoxDecoration(
                      color:
                          _isGettingLocation
                              ? const Color(0xFF590bbe).withOpacity(0.8)
                              : Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(
                        100 * UIUtils.widthMultiplier,
                      ),
                    ),
                    child:
                        _isGettingLocation
                            ? Center(
                              child: SizedBox(
                                width: UIUtils.spacing16,
                                height: UIUtils.spacing16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2 * UIUtils.widthMultiplier,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        Colors.white,
                                      ),
                                ),
                              ),
                            )
                            : IconButton(
                              padding: EdgeInsets.zero,
                              icon: Icon(
                                Icons.my_location,
                                color: Colors.white,
                                size: 18 * UIUtils.widthMultiplier,
                              ),
                              onPressed: _getCurrentLocation,
                            ),
                  ),
                ],
              ),
            ),

            // Map with overlayed elements
            Expanded(
              child: Stack(
                children: [
                  // Map fills the entire remaining space
                  mp.MapWidget(
                    onMapCreated: _onMapCreated,
                    onTapListener: _onMapTapped,
                  ),

                  // Overlayed UI elements
                  Positioned(
                    top: 16,
                    left: 24,
                    right: 24,
                    child: Column(
                      children: [
                        // Search bar
                        GestureDetector(
                          onTap: _openSearch,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.95),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.2),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.search,
                                    color: Colors.black.withOpacity(0.7),
                                    size: UIUtils.iconSizeMedium,
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    'Search for places or addresses...',
                                    style: TextStyle(
                                      color: Colors.black.withOpacity(0.7),
                                      fontSize: UIUtils.responsiveFontSize(16),
                                      fontFamily: 'Nunito',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),



                        // Instructions
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.95),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: ReportTheme.accentText.withOpacity(0.3),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  size: 16,
                                  color: ReportTheme.accentText,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Tap anywhere on the map to select your location or use GPS button',
                                    style: TextStyle(
                                      color: Colors.black87,
                                      fontSize: 12,
                                      fontFamily: AppTheme.bodyFontFamily,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),

                  // Bottom overlay (location info + button)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.3),
                          ],
                        ),
                      ),
                      child: Column(
                        children: [
                          // Selected location info
                          Container(
                            margin: const EdgeInsets.all(24.0),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.95),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: ReportTheme.cardBorder),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on,
                                      color: ReportTheme.accentText,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Selected Location',
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 16,
                                        fontFamily: AppTheme.bodyFontFamily,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                _isLoadingAddress
                                    ? Row(
                                      children: [
                                        SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                  ReportTheme.accentText,
                                                ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          'Loading address...',
                                          style: TextStyle(
                                            color: Colors.black54,
                                            fontSize: 14,
                                            fontFamily: AppTheme.bodyFontFamily,
                                          ),
                                        ),
                                      ],
                                    )
                                    : Text(
                                      _selectedAddress,
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 14,
                                        fontFamily: AppTheme.bodyFontFamily,
                                      ),
                                    ),
                              ],
                            ),
                          ),

                          // Confirm button
                          Padding(
                            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                            child: SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed:
                                    _selectedPosition != null
                                        ? () => Navigator.of(
                                          context,
                                        ).pop(_selectedPosition)
                                        : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF590bbe),
                                  foregroundColor: Colors.white,
                                  disabledBackgroundColor: const Color(
                                    0xFF590bbe,
                                  ).withOpacity(0.5),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  elevation: 4,
                                  shadowColor: Colors.black.withOpacity(0.3),
                                ),
                                child: Text(
                                  'Confirm Location',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontFamily: AppTheme.bodyFontFamily,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
