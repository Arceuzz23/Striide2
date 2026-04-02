import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:striide_flutter/core/utils/animations.dart';
import 'package:striide_flutter/core/utils/logger.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';
import 'package:striide_flutter/features/profile/models/profile_model.dart';
import 'package:striide_flutter/features/profile/widgets/profile_header_widget.dart';
import 'package:striide_flutter/features/profile/widgets/location_info_widget.dart';
import 'package:striide_flutter/features/profile/widgets/stats_widget.dart';
import 'package:striide_flutter/features/profile/widgets/friend_suggestions_widget.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  ProfileModel? _profile;
  bool _isLoading = true;
  String? _error;
  bool _isRefreshing = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    if (_isRefreshing) return; // Prevent multiple simultaneous refreshes

    try {
      setState(() {
        _isLoading = true;
        _error = null;
        _isRefreshing = true;
      });

      final supabase = Supabase.instance.client;
      final user = supabase.auth.currentUser;

      if (user == null) {
        throw Exception('User not logged in');
      }

      AppLogger.info('Loading profile for user: ${user.id}');

      // Query with user_id (correct column)
      dynamic response =
          await supabase
              .from('profiles')
              .select('*')
              .eq('user_id', user.id)
              .maybeSingle();

      if (response == null) {
        AppLogger.warning('No profile found for user: ${user.id}');
        throw Exception(
          'Profile not found. Please complete your profile setup.',
        );
      }

      AppLogger.info('Profile loaded successfully');

      final profile = ProfileModel.fromJson(response);

      if (mounted) {
        setState(() {
          _profile = profile;
          _isLoading = false;
          _isRefreshing = false;
        });
      }
    } catch (error) {
      AppLogger.error('Error loading profile: $error');
      if (mounted) {
        setState(() {
          _error = error.toString();
          _isLoading = false;
          _isRefreshing = false;
        });
      }
    }
  }

  void _refreshProfileAfterEdit() {
    if (!_isRefreshing) {
      _loadProfile();
    }
  }

  Future<void> _showLogoutConfirmation() async {
    final bool? shouldLogout = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF3F3F4A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Logout',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w600,
            ),
          ),
          content: const Text(
            'Are you sure you want to logout?',
            style: TextStyle(color: Colors.white70, fontFamily: 'Nunito'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text(
                'No',
                style: TextStyle(color: Colors.white70, fontFamily: 'Nunito'),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text(
                'Confirm',
                style: TextStyle(
                  color: Color(0xFFe3ceff),
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (shouldLogout == true) {
      await _handleLogout();
    }
  }

  Future<void> _handleLogout() async {
    try {
      AppLogger.auth('User logout initiated');
      await Supabase.instance.client.auth.signOut();

      if (mounted) {
        AppLogger.auth('User logout successful');
        context.go('/auth');
      }
    } catch (error) {
      AppLogger.error('Logout error: $error');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Logout failed: $error',
              style: const TextStyle(fontFamily: 'Nunito'),
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Scaffold(
      backgroundColor: const Color(0xFF292732),
      body: SafeArea(
        child:
            _isLoading
                ? _buildLoadingState()
                : _error != null
                ? _buildErrorState()
                : _profile != null
                ? _buildProfileContent()
                : _buildEmptyState(),
      ),
    );
  }

  String _getErrorMessage(String? error) {
    if (error == null) return 'Unknown error occurred';

    if (error.contains('Profile not found')) {
      return 'Profile not found. Please complete your profile setup.';
    }

    if (error.contains('network')) {
      return 'Network error. Please check your internet connection.';
    }

    if (error.contains('timeout')) {
      return 'Request timed out. Please try again.';
    }

    return error.length > 100 ? '${error.substring(0, 100)}...' : error;
  }

  Widget _buildLoadingState() {
    return Center(
      child: FadeInWidget(
        duration: AppAnimations.normalDuration,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFe3ceff)),
            ),
            UIUtils.verticalSpace16,
            Text(
              'Loading your profile...',
              style: TextStyle(
                color: Colors.white,
                fontSize: UIUtils.responsiveFontSize(16),
                fontFamily: 'Nunito',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Container(
        padding: UIUtils.horizontalPadding24,
        child: FadeInWidget(
          duration: AppAnimations.normalDuration,
          slideOffset: const Offset(0.0, 0.3),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64 * UIUtils.widthMultiplier,
                color: Colors.red.shade400,
              ),
              UIUtils.verticalSpace16,
              Text(
                'Failed to load profile',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: UIUtils.responsiveFontSize(20),
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Montserrat',
                ),
              ),
              UIUtils.verticalSpace8,
              Text(
                _getErrorMessage(_error),
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: UIUtils.responsiveFontSize(14),
                  fontFamily: 'Nunito',
                ),
                textAlign: TextAlign.center,
              ),
              UIUtils.verticalSpace24,
              AnimatedButton(
                onPressed: _loadProfile,
                child: ElevatedButton(
                  onPressed: null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFe3ceff),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: UIUtils.spacing24,
                      vertical: UIUtils.spacing12,
                    ),
                  ),
                  child: const Text('Retry'),
                ),
              ),
              UIUtils.verticalSpace16,
              AnimatedButton(
                onPressed: _showLogoutConfirmation,
                child: TextButton(
                  onPressed: null,
                  child: Text(
                    'Logout',
                    style: TextStyle(
                      color: const Color(0xFFD4AF37),
                      fontSize: UIUtils.responsiveFontSize(14),
                      fontFamily: 'Nunito',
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

  Widget _buildEmptyState() {
    return Center(
      child: Container(
        padding: UIUtils.horizontalPadding24,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.person_outline,
              size: 64 * UIUtils.widthMultiplier,
              color: Colors.white.withOpacity(0.5),
            ),
            UIUtils.verticalSpace16,
            Text(
              'Profile not found',
              style: TextStyle(
                color: Colors.white,
                fontSize: UIUtils.responsiveFontSize(20),
                fontWeight: FontWeight.bold,
                fontFamily: 'Montserrat',
              ),
            ),
            UIUtils.verticalSpace8,
            Text(
              'Please complete your profile setup',
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: UIUtils.responsiveFontSize(14),
                fontFamily: 'Nunito',
              ),
            ),
            UIUtils.verticalSpace24,
            ElevatedButton(
              onPressed: () {
                // TODO: Navigate to profile setup
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFe3ceff),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: UIUtils.spacing24,
                  vertical: UIUtils.spacing12,
                ),
              ),
              child: const Text('Complete Profile'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileContent() {
    Future<bool> onWillPop() async {
      // Handle back button press - navigate back to home instead of exiting app
      if (context.canPop()) {
        context.pop();
      } else {
        context.go('/home');
      }
      return false; // Prevent default back button behavior
    }

    return RefreshIndicator(
      onRefresh: _loadProfile,
      color: const Color(0xFFe3ceff),
      backgroundColor: const Color(0xFF3F3F4A),
      child: PopScope(
        canPop: false,
        onPopInvoked: (didPop) async {
          if (!didPop) {
            await onWillPop();
          }
        },
        child: Stack(
          children: [
            SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: StaggeredList(
                itemDelay: const Duration(milliseconds: 150),
                itemDuration: AppAnimations.normalDuration,
                children: [
                  // Profile Header
                  ProfileHeaderWidget(
                    profile: _profile!,
                    onProfileUpdated: _refreshProfileAfterEdit,
                  ),

                  UIUtils.verticalSpace16,

                  // Location Information
                  LocationInfoWidget(profile: _profile!),

                  UIUtils.verticalSpace32,

                  // Stats
                  StatsWidget(
                    friendsCount: _profile!.friends ?? 0,
                    reportsCount: _profile!.reports ?? 0,
                  ),

                  UIUtils.verticalSpace32,

                  // Friend Suggestions
                  const FriendSuggestionsWidget(),

                  UIUtils.verticalSpace100, // Extra padding at bottom
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
