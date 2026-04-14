import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:striide_flutter/core/constants/painter.dart';
import 'package:striide_flutter/features/home/screens/map.dart';
import 'package:striide_flutter/features/home/widgets/centerButton.dart';
import 'package:striide_flutter/features/home/widgets/featureButton.dart';
import 'package:striide_flutter/features/home/widgets/profile_button.dart';
import 'package:striide_flutter/features/home/widgets/menu_button.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:geolocator/geolocator.dart' as gl;
import 'package:striide_flutter/core/widgets/place_search_delegate.dart';
import 'package:striide_flutter/core/models/place_suggestion.dart';

import 'package:striide_flutter/providers/location_provider.dart';
import 'package:striide_flutter/features/friends/services/friends_service.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late AnimationController _profileButtonController;
  late AnimationController _menuButtonController;
  late AnimationController _featurePanelController;
  late Animation<double> _profileButtonFadeAnimation;
  late Animation<double> _menuButtonFadeAnimation;
  late Animation<double> _featurePanelFadeAnimation;
  late Animation<Offset> _profileButtonSlideAnimation;
  late Animation<Offset> _menuButtonSlideAnimation;
  late Animation<Offset> _featurePanelSlideAnimation;

  // Search mode
  bool _isSearchMode = false;

  // Search history
  final List<PlaceSuggestion> _searchHistory = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Get current location for search prioritization
    _getCurrentUserLocation();

    // Initialize animation controllers
    _profileButtonController = AnimationController(
      duration: AppAnimations.slowDuration,
      vsync: this,
    );

    _menuButtonController = AnimationController(
      duration: AppAnimations.slowDuration,
      vsync: this,
    );

    _featurePanelController = AnimationController(
      duration: AppAnimations.slowDuration,
      vsync: this,
    );

    // Initialize fade animations
    _profileButtonFadeAnimation = CurvedAnimation(
      parent: _profileButtonController,
      curve: Curves.easeOut,
    );

    _menuButtonFadeAnimation = CurvedAnimation(
      parent: _menuButtonController,
      curve: Curves.easeOut,
    );

    _featurePanelFadeAnimation = CurvedAnimation(
      parent: _featurePanelController,
      curve: Curves.easeOut,
    );

    // Initialize slide animations
    _profileButtonSlideAnimation = Tween<Offset>(
      begin: const Offset(-2.0, 0.0), // Start from left
      end: Offset.zero,
    ).animate(_profileButtonFadeAnimation);

    _menuButtonSlideAnimation = Tween<Offset>(
      begin: const Offset(2.0, 0.0), // Start from right
      end: Offset.zero,
    ).animate(_menuButtonFadeAnimation);

    _featurePanelSlideAnimation = Tween<Offset>(
      begin: const Offset(2.0, 0.0), // Start from right
      end: Offset.zero,
    ).animate(_featurePanelFadeAnimation);

    // Start animations with delay
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        _profileButtonController.forward();
      }
    });

    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) {
        _menuButtonController.forward();
      }
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        _featurePanelController.forward();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _profileButtonController.dispose();
    _menuButtonController.dispose();
    _featurePanelController.dispose();

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Show friend request popup when app comes back to foreground
    if (state == AppLifecycleState.resumed) {
      _checkAndShowFriendRequestPopup();
    }
  }

  Future<void> _checkAndShowFriendRequestPopup() async {
    try {
      // Wait a bit for the app to stabilize
      await Future.delayed(const Duration(milliseconds: 500));

      if (!mounted) return;

      final hasNewRequests =
          await FriendRequestNotificationService.hasNewFriendRequests();

      if (hasNewRequests) {
        final requests = await FriendsService.getFriendRequests();
        if (requests.isNotEmpty && mounted) {
          // Show snackbar instead of dialog
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                requests.length == 1
                    ? 'New friend request'
                    : 'New friend requests (${requests.length})',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              backgroundColor: const Color(0xFFFF6B35),
              duration: const Duration(seconds: 3),
              action: SnackBarAction(
                label: 'View',
                textColor: Colors.white,
                onPressed: () {
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  context.push('/friends');
                },
              ),
            ),
          );
          // Don't mark as viewed immediately - let user see them in friends screen
        }
      }
    } catch (e) {
      AppLogger.error('Error checking for friend request popup: $e');
    }
  }

  // Get current user location for search prioritization
  Future<void> _getCurrentUserLocation() async {
    try {
      bool serviceEnabled = await gl.Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return;

      gl.LocationPermission permission = await gl.Geolocator.checkPermission();
      if (permission == gl.LocationPermission.denied) {
        permission = await gl.Geolocator.requestPermission();
        if (permission == gl.LocationPermission.denied) return;
      }

      if (permission == gl.LocationPermission.deniedForever) return;

      await gl.Geolocator.getCurrentPosition(
        locationSettings: const gl.LocationSettings(
          accuracy: gl.LocationAccuracy.medium,
          timeLimit: Duration(seconds: 10),
        ),
      );

      setState(() {});
    } catch (e) {
      // Silently handle location errors
    }
  }

  // Search methods
  Future<void> _openSearch() async {
    // Get current user location
    gl.Position? userLocation;
    try {
      final locationState = ref.read(locationProvider).whenOrNull(data: (v) => v);
      userLocation = locationState?.currentPosition;

      // If no cached location, try to get current location quickly
      if (userLocation == null) {
        bool hasPermission = await gl.Geolocator.isLocationServiceEnabled();
        if (hasPermission) {
          gl.LocationPermission permission =
              await gl.Geolocator.checkPermission();
          if (permission == gl.LocationPermission.whileInUse ||
              permission == gl.LocationPermission.always) {
            userLocation = await gl.Geolocator.getCurrentPosition(
              desiredAccuracy: gl.LocationAccuracy.medium,
              timeLimit: const Duration(seconds: 5),
            ).timeout(const Duration(seconds: 5));
          }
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
        _searchHistory.removeWhere(
          (item) =>
              item.title == result.title &&
              item.lat == result.lat &&
              item.lng == result.lng,
        );
        _searchHistory.insert(0, result);
        if (_searchHistory.length > 10) {
          _searchHistory.removeLast();
        }
      });

      // Move camera to the selected location
      mapScreenKey.currentState?.moveCameraToLocation(
        result.lat,
        result.lng,
        zoom: 16.0,
      );

      // Add search result marker to the map
      await _addSearchResultMarker(result);

      AppLogger.info(
        'Selected place: ${result.title} at (${result.lat}, ${result.lng})',
      );

      // Show feedback
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Showing ${result.title}',
            style: const TextStyle(fontFamily: 'Inter'),
          ),
          backgroundColor: const Color(0xFF590bbe),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  // Add search result marker to the map
  Future<void> _addSearchResultMarker(PlaceSuggestion result) async {
    try {
      // Access the map state to add a simple marker
      final mapState = mapScreenKey.currentState;
      if (mapState != null) {
        // Log the search result for now - marker integration can be added later
        AppLogger.info(
          'Added search result marker for: ${result.title} at (${result.lat}, ${result.lng})',
        );
      }
    } catch (e) {
      AppLogger.error('Error adding search result marker: $e');
    }
  }

  void _exitSearchMode() {
    setState(() {
      _isSearchMode = false;
    });
  }

  // Pan camera to user's current location
  Future<void> _panToCurrentLocation() async {
    try {
      // Get current location from the location provider
      final locationState = ref.read(locationProvider).whenOrNull(data: (v) => v);
      gl.Position? userLocation = locationState?.currentPosition;

      // If no cached location, try to get current location
      if (userLocation == null) {
        bool hasPermission = await gl.Geolocator.isLocationServiceEnabled();
        if (hasPermission) {
          gl.LocationPermission permission =
              await gl.Geolocator.checkPermission();
          if (permission == gl.LocationPermission.whileInUse ||
              permission == gl.LocationPermission.always) {
            userLocation = await gl.Geolocator.getCurrentPosition(
              desiredAccuracy: gl.LocationAccuracy.medium,
              timeLimit: const Duration(seconds: 3),
            ).timeout(const Duration(seconds: 3));
          }
        }
      }

      if (userLocation != null) {
        // Move camera to current location
        mapScreenKey.currentState?.moveCameraToLocation(
          userLocation.latitude,
          userLocation.longitude,
          zoom: 16.0,
        );

        AppLogger.info('Camera panned to current location');

        // Show subtle feedback
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'Showing your current location',
              style: TextStyle(fontFamily: 'Inter'),
            ),
            backgroundColor: const Color(0xFF590bbe),
            duration: const Duration(seconds: 2),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Location access required',
              style: TextStyle(fontFamily: 'Inter'),
            ),
            backgroundColor: Colors.orange,
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      AppLogger.error('Error panning to current location: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Location access required',
            style: TextStyle(fontFamily: 'Inter'),
          ),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Initialize UIUtils with current context
    UIUtils.init(context);

    final colorScheme = Theme.of(context).colorScheme;

    CustomPaint feedbackIcon = CustomPaint(
      size: Size(
        UIUtils.homeFeatureIconSize,
        UIUtils.homeFeatureIconSize * 0.9583333333333334,
      ),
      painter: feedbackIconPainter(),
    );

    CustomPaint reportIcon = CustomPaint(
      size: Size(
        UIUtils.homeFeatureIconSize,
        UIUtils.homeFeatureIconSize * 1.1153846153846154,
      ),
      painter: reportIconPainter(),
    );

    return PopScope(
      canPop: false, // Prevent default back behavior
      onPopInvoked: (bool didPop) async {
        if (didPop) return;

        // Show confirmation dialog
        final shouldExit = await _showExitConfirmationDialog();
        if (shouldExit && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        body: Container(
          width: UIUtils.screenWidth,
          height: UIUtils.screenHeight,
          decoration: BoxDecoration(gradient: AppTheme.primaryGradient),
          child: Stack(
            children: [
              MapScreen(key: mapScreenKey),

              // Search bar frame (only visible in search mode)
              if (_isSearchMode)
                Positioned(
                  top: UIUtils.spacing32,
                  left: UIUtils.spacing20,
                  right: UIUtils.spacing20,
                  child: GestureDetector(
                    onTap: _openSearch,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.search,
                              color: Colors.black.withOpacity(0.6),
                              size: 22,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Search places, addresses, or explore...',
                                style: TextStyle(
                                  color: Colors.black.withOpacity(0.6),
                                  fontSize: UIUtils.responsiveFontSize(16),
                                  fontFamily: 'Nunito',
                                ),
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.close,
                                color: Colors.black.withOpacity(0.6),
                                size: 20,
                              ),
                              onPressed: () {
                                _exitSearchMode();
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

              // Floating location button (visible in search mode)
              if (_isSearchMode)
                Positioned(
                  top: UIUtils.spacing32 + 70, // Below the search bar
                  right: UIUtils.spacing20,
                  child: Material(
                    color: Colors.transparent,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                            spreadRadius: 2,
                          ),
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 32,
                            offset: const Offset(0, 16),
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: InkWell(
                        onTap: _panToCurrentLocation,
                        borderRadius: BorderRadius.circular(16),
                        child: SizedBox(
                          width: 48,
                          height: 48,
                          child: Icon(
                            Icons.my_location,
                            size: 24,
                            color: const Color(0xFF590bbe),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              // Profile button at bottom-left (responsive positioning)
              if (!_isSearchMode)
                Positioned(
                  top: UIUtils.spacing32,
                  left: UIUtils.spacing20,
                  child: FadeTransition(
                    opacity: _profileButtonFadeAnimation,
                    child: SlideTransition(
                      position: _profileButtonSlideAnimation,
                      child: const ProfileButton(),
                    ),
                  ),
                ),

              // Menu button at top-right (responsive positioning)
              if (!_isSearchMode)
                Positioned(
                  top: UIUtils.spacing32,
                  right: UIUtils.spacing20,
                  child: FadeTransition(
                    opacity: _menuButtonFadeAnimation,
                    child: SlideTransition(
                      position: _menuButtonSlideAnimation,
                      child: MenuButton(onSearchPressed: _openSearch),
                    ),
                  ),
                ),

              // Feature panel on the right side (responsive positioning)
              if (!_isSearchMode)
                Positioned(
                  bottom: UIUtils.spacing64, // Dynamic top positioning
                  right: UIUtils.homeFeaturePanelRightOffset,
                  child: FadeTransition(
                    opacity: _featurePanelFadeAnimation,
                    child: SlideTransition(
                      position: _featurePanelSlideAnimation,
                      child: Container(
                        width: UIUtils.homeFeaturePanelWidth,
                        height: UIUtils.homeFeaturePanelHeight,
                        decoration: BoxDecoration(
                          color: colorScheme.surface.withOpacity(0.5),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(
                              UIUtils.cardBorderRadius * 2,
                            ),
                            bottomLeft: Radius.circular(
                              UIUtils.cardBorderRadius * 2,
                            ),
                          ),
                        ),
                        child: Column(
                          children: [
                            UIUtils.verticalSpace20,
                            FeatureButton("Feedback", feedbackIcon, context),
                            UIUtils.verticalSpace24,
                            FeatureButton("Report", reportIcon, context),
                            UIUtils.verticalSpace24,
                            CenterButton(
                              onTap: () {
                                mapScreenKey.currentState
                                    ?.centerOnCurrentLocation();
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<bool> _showExitConfirmationDialog() async {
    return await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return AlertDialog(
              backgroundColor: const Color(0xFF3F3F4A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Text(
                'Exit Striide?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: UIUtils.responsiveFontSize(18),
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Nunito',
                ),
              ),
              content: Text(
                'Are you sure you want to exit the app?',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: UIUtils.responsiveFontSize(14),
                  fontFamily: 'Nunito',
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      color: Color(0xFF9E9E9E),
                      fontSize: 14,
                      fontFamily: 'Nunito',
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text(
                    'Exit',
                    style: TextStyle(
                      color: Color(0xFFFF6B35),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Nunito',
                    ),
                  ),
                ),
              ],
            );
          },
        ) ??
        false; // Return false if dialog is dismissed
  }
}
