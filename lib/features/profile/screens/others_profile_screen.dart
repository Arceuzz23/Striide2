import 'dart:async';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:striide_flutter/features/profile/models/profile_model.dart';
import 'package:striide_flutter/features/friends/services/friends_service.dart';
import 'package:striide_flutter/features/friends/screens/friend_view_all_screen.dart';
import 'package:striide_flutter/features/friends/screens/friends_screen.dart';

class OthersProfileScreen extends StatefulWidget {
  final Map<String, dynamic> friendData;

  const OthersProfileScreen({super.key, required this.friendData});

  @override
  State<OthersProfileScreen> createState() => _OthersProfileScreenState();
}

class _OthersProfileScreenState extends State<OthersProfileScreen>
    with WidgetsBindingObserver {
  ProfileModel? _profile;
  bool _isLoading = true;
  String? _error;
  List<Map<String, dynamic>> _mutualFriends = [];
  int _friendsCount = 0;
  int _reportsCount = 0;
  bool _isLoadingStats = false;
  String _relationshipStatus = 'Loading...';
  Timer? _refreshTimer;

  // Add friend request status tracking
  Map<String, dynamic>? _friendRequestStatus;
  bool _isLoadingFriendRequest = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadProfile();
    _setupPeriodicRefresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _refreshTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Refresh stats when app comes back to foreground
    if (state == AppLifecycleState.resumed) {
      _loadUserStats();
      _loadFriendRequestStatus();
    }
  }

  void _setupPeriodicRefresh() {
    // Refresh stats every 20 seconds
    _refreshTimer = Timer.periodic(const Duration(seconds: 20), (timer) {
      if (mounted && _profile != null) {
        _loadUserStats();
        _loadFriendRequestStatus();
      }
    });
  }

  Future<void> _loadProfile() async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
      });

      AppLogger.info('Loading profile from friend data');

      // Convert friend data to ProfileModel
      final profile = ProfileModel.fromJson(widget.friendData);

      // Check if this is the current user's own profile
      final currentUser = Supabase.instance.client.auth.currentUser;
      if (currentUser != null && currentUser.id == profile.id) {
        AppLogger.warning(
          'Attempted to view own profile in OthersProfileScreen',
        );
        if (mounted) {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Cannot view your own profile here. Use the Profile tab.',
              ),
              backgroundColor: Color(0xFF2196F3),
            ),
          );
        }
        return;
      }

      if (mounted) {
        setState(() {
          _profile = profile;
          _isLoading = false;
        });

        // Load the user's stats (friends and reports count)
        _loadUserStats();

        // Load relationship information
        _loadRelationship();

        // Load friend request status
        _loadFriendRequestStatus();
      }
    } catch (error) {
      AppLogger.error('Error loading profile: $error');
      if (mounted) {
        setState(() {
          _error = error.toString();
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _loadRelationship() async {
    try {
      final currentUser = Supabase.instance.client.auth.currentUser;
      if (currentUser == null || _profile == null) return;

      AppLogger.info('Loading relationship with user: ${_profile!.id}');

      // Get display relationship
      final relation = await RelationsService.getDisplayRelation(
        currentUser.id,
        _profile!.id,
      );

      // Get detailed relationship information
      final detailedRelation = await RelationsService.getDetailedRelationship(
        currentUser.id,
        _profile!.id,
      );

      if (mounted) {
        setState(() {
          _relationshipStatus = relation;
          // Update mutual friends from the relationship service
          _mutualFriends = List<Map<String, dynamic>>.from(
            detailedRelation['mutual_friends'] ?? [],
          );
        });
      }

      AppLogger.success(
        'Relationship loaded: $relation with ${_mutualFriends.length} mutual friends',
      );
    } catch (e, stackTrace) {
      AppLogger.exception(
        Exception('Failed to load relationship: $e'),
        stackTrace,
        context: 'OthersProfileScreen._loadRelationship',
      );
      if (mounted) {
        setState(() {
          _relationshipStatus = 'Unknown';
        });
      }
    }
  }

  Future<void> _loadFriendRequestStatus() async {
    try {
      final currentUser = Supabase.instance.client.auth.currentUser;
      if (currentUser == null || _profile == null) return;

      setState(() {
        _isLoadingFriendRequest = true;
      });

      final status = await FriendsService.getFriendRequestStatus(
        currentUser.id,
        _profile!.id,
      );

      if (mounted) {
        setState(() {
          _friendRequestStatus = status;
          _isLoadingFriendRequest = false;
        });
      }

      AppLogger.info('Friend request status loaded: $status');
    } catch (e) {
      AppLogger.error('Error loading friend request status: $e');
      if (mounted) {
        setState(() {
          _friendRequestStatus = {'status': 'none'};
          _isLoadingFriendRequest = false;
        });
      }
    }
  }

  Future<void> _loadUserStats() async {
    try {
      AppLogger.info('Loading user stats for user: ${_profile?.id}');

      if (_profile?.id == null) {
        AppLogger.warning('Profile ID is null, cannot load user stats');
        return;
      }

      setState(() {
        _isLoadingStats = true;
      });

      // Fetch friends count and reports count in parallel
      final futures = await Future.wait([
        FriendsService.getFriendsCountForUser(_profile!.id),
        FriendsService.getReportsCountForUser(_profile!.id),
      ]);

      if (mounted) {
        setState(() {
          _friendsCount = futures[0];
          _reportsCount = futures[1];
          _isLoadingStats = false;
        });
      }

      AppLogger.success(
        'Successfully loaded user stats: $_friendsCount friends, $_reportsCount reports',
      );
    } catch (error) {
      AppLogger.error('Error loading user stats: $error');
      if (mounted) {
        setState(() {
          _friendsCount = 0;
          _reportsCount = 0;
          _isLoadingStats = false;
        });
      }
    }
  }

  Future<void> _sendFriendRequest() async {
    try {
      setState(() {
        _isLoadingFriendRequest = true;
      });

      AppLogger.info('Sending friend request to: ${_profile!.id}');

      final success = await FriendsService.sendFriendRequest(_profile!.id);

      if (success) {
        // Reload friend request status
        await _loadFriendRequestStatus();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Friend request sent! 🎉'),
              backgroundColor: Color(0xFF4CAF50),
            ),
          );
        }

        AppLogger.success('Friend request sent successfully');
      } else {
        if (mounted) {
          setState(() {
            _isLoadingFriendRequest = false;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to send friend request'),
              backgroundColor: Color(0xFFFF5252),
            ),
          );
        }
      }
    } catch (error) {
      AppLogger.error('Error sending friend request: $error');
      if (mounted) {
        setState(() {
          _isLoadingFriendRequest = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to send friend request'),
            backgroundColor: Color(0xFFFF5252),
          ),
        );
      }
    }
  }

  Future<void> _acceptFriendRequest() async {
    try {
      setState(() {
        _isLoadingFriendRequest = true;
      });

      AppLogger.info('Accepting friend request from: ${_profile!.id}');

      final success = await FriendsService.acceptFriendRequest(_profile!.id);

      if (success) {
        // Reload both relationship and friend request status
        await Future.wait([_loadRelationship(), _loadFriendRequestStatus()]);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Friend request accepted! 🎉'),
              backgroundColor: Color(0xFF4CAF50),
            ),
          );
        }

        AppLogger.success('Friend request accepted successfully');
      } else {
        if (mounted) {
          setState(() {
            _isLoadingFriendRequest = false;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to accept friend request'),
              backgroundColor: Color(0xFFFF5252),
            ),
          );
        }
      }
    } catch (error) {
      AppLogger.error('Error accepting friend request: $error');
      if (mounted) {
        setState(() {
          _isLoadingFriendRequest = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to accept friend request'),
            backgroundColor: Color(0xFFFF5252),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Scaffold(
      backgroundColor: const Color(0xFF282632),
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
              'Loading profile...',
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
                _error ?? 'Unknown error occurred',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                  child: const Text('Retry'),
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
              color: Colors.white.withValues(alpha: 0.5),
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
              'Unable to load profile data',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: UIUtils.responsiveFontSize(14),
                fontFamily: 'Nunito',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileContent() {
    return RefreshIndicator(
      onRefresh: _loadProfile,
      color: const Color(0xFFe3ceff),
      backgroundColor: const Color(0xFF3F3F4A),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: StaggeredList(
          itemDelay: const Duration(milliseconds: 150),
          itemDuration: AppAnimations.normalDuration,
          children: [
            // Profile Header
            _buildProfileHeader(),

            UIUtils.verticalSpace16,

            // Location Information
            _buildLocationInfo(),

            UIUtils.verticalSpace32,

            // Stats
            _buildStats(),

            UIUtils.verticalSpace32,

            // Mutual Friends
            _buildMutualFriends(),

            UIUtils.verticalSpace32,

            // Action Buttons
            _buildActionButtons(),

            UIUtils.verticalSpace100, // Extra padding at bottom
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    // Don't show buttons if we're already friends
    if (_relationshipStatus == 'My friend') {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: _getActionButton(),
    );
  }

  Widget _getActionButton() {
    if (_isLoadingFriendRequest || _friendRequestStatus == null) {
      return _buildLoadingButton();
    }

    final status = _friendRequestStatus!['status'] as String;

    switch (status) {
      case 'sent':
        return _buildFriendRequestSentButton();
      case 'received':
        return _buildAcceptFriendRequestButton();
      case 'none':
      default:
        return _buildSendFriendRequestButton();
    }
  }

  Widget _buildLoadingButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFF6B7280),
        borderRadius: BorderRadius.circular(28),
      ),
      child: const Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildSendFriendRequestButton() {
    return AnimatedButton(
      onPressed: _sendFriendRequest,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFF7C3AED),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF7C3AED).withValues(alpha: 0.35),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.person_add, color: Colors.white, size: 24),
              SizedBox(width: 12),
              Text(
                'Send Friend Request',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Nunito',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAcceptFriendRequestButton() {
    return AnimatedButton(
      onPressed: _acceptFriendRequest,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFF4CAF50),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF4CAF50).withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, color: Colors.white, size: 24),
              SizedBox(width: 12),
              Text(
                'Accept Friend Request',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Nunito',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFriendRequestSentButton() {
    return GestureDetector(
      onTap: () => _showCancelFriendRequestDialog(),
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFF9E9E9E),
          borderRadius: BorderRadius.circular(28),
        ),
        child: const Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.schedule, color: Colors.white, size: 24),
              SizedBox(width: 12),
              Text(
                'Friend Request Sent',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Nunito',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCancelFriendRequestDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF3F3F4A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Cancel Friend Request',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w600,
            ),
          ),
          content: const Text(
            'Are you sure you want to cancel this friend request?',
            style: TextStyle(color: Colors.white70, fontFamily: 'Nunito'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                'No',
                style: TextStyle(color: Colors.white70, fontFamily: 'Nunito'),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _cancelFriendRequest();
              },
              child: const Text(
                'Yes, Cancel',
                style: TextStyle(
                  color: Colors.red,
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _cancelFriendRequest() async {
    if (_friendRequestStatus == null) return;

    setState(() {
      _isLoadingFriendRequest = true;
    });

    try {
      final success = await FriendsService.cancelFriendRequest(_profile!.id);

      if (success) {
        setState(() {
          _friendRequestStatus = {
            'status': 'none',
            'inviter_id': null,
            'invite_id': null,
          };
          _isLoadingFriendRequest = false;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Friend request cancelled'),
              backgroundColor: Color(0xFF757575),
              duration: Duration(seconds: 2),
            ),
          );
        }
      } else {
        setState(() {
          _isLoadingFriendRequest = false;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to cancel friend request'),
              backgroundColor: Color(0xFFFF5252),
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      setState(() {
        _isLoadingFriendRequest = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error cancelling friend request'),
            backgroundColor: Color(0xFFFF5252),
            duration: Duration(seconds: 3),
          ),
        );
      }
    }
  }

  String _getMutualFriendsHeaderText() {
    if (_mutualFriends.isEmpty) {
      return 'No mutual friends';
    } else {
      return 'You have ${_mutualFriends.length} mutual friends';
    }
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Header row with back button, title, and menu
          Row(
            children: [
              CustomBackButton(
                onPressed: () => Navigator.pop(context),
                size: 35,
                borderRadius: 100,
                iconSize: 20,
              ),
            ],
          ),

          UIUtils.verticalSpace4,

          // User name
          Text(
            _profile!.fullName,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              fontFamily: "Nunito",
            ),
          ),

          UIUtils.verticalSpace8,

          // Username
          if (_profile!.username != null)
            Text(
              '@${_profile!.username!}',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white.withValues(alpha: 0.7),
                fontFamily: "Nunito",
              ),
            ),

          UIUtils.verticalSpace8,

          // Member since
          if (_profile!.memberSince.isNotEmpty)
            Text(
              "Strider since ${_profile!.memberSince}",
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.6),
                fontSize: 16,
                fontFamily: 'Nunito',
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLocationInfo() {
    final locations = _profile!.locationInfo;

    if (locations.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF3F3F4A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children:
            locations.map((location) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    location['city'] ?? '',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    location['emoji'] ?? '',
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              );
            }).toList(),
      ),
    );
  }

  Widget _buildStats() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF3F3F4A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Friends row (make it clickable)
          GestureDetector(
            onTap: () {
              // Navigate to friends screen showing this user's friends
              Navigator.push(
                context,
                AppAnimations.slideTransition(
                  FriendsScreen(
                    userId: _profile!.id,
                    userName: _profile!.firstName ?? _profile!.fullName,
                    isViewingOwnFriends: false,
                  ),
                  begin: const Offset(1.0, 0.0),
                ),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Friends',
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.white,
                    decorationThickness: 2,
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: 'Nunito',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Row(
                  children: [
                    _isLoadingStats
                        ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Color(0xFFE5B73B),
                            ),
                          ),
                        )
                        : Text(
                          '$_friendsCount',
                          style: const TextStyle(
                            color: Color(0xFFE5B73B),
                            fontSize: 16,
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Reports row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Number of reports',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w500,
                ),
              ),
              _isLoadingStats
                  ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFFE5B73B),
                      ),
                    ),
                  )
                  : Text(
                    '$_reportsCount',
                    style: const TextStyle(
                      color: Color(0xFFE5B73B),
                      fontSize: 16,
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMutualFriends() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _getMutualFriendsHeaderText(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (_mutualFriends.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      AppAnimations.scaleTransition(
                        FriendViewAllScreen(
                          friendName: _profile!.firstName ?? 'Friend',
                          friendId: _profile!.id,
                        ),
                        begin: 0.9,
                      ),
                    );
                  },
                  child: const Text(
                    'View all',
                    style: TextStyle(
                      color: Color(0xFFe3ceff),
                      fontSize: 14,
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFFe3ceff),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 16),

          // Mutual friends list or empty state
          if (_mutualFriends.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF3F3F4A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: 48,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No mutual friends yet',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 16,
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Start connecting to find common friends',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 14,
                        fontFamily: 'Nunito',
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            // Show mutual friends with improved layout
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF3F3F4A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: FutureBuilder<List<Widget>>(
                future: Future.wait(
                  _mutualFriends
                      .take(3)
                      .map((friend) => _buildMutualFriendCard(friend)),
                ),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error loading mutual friends'));
                  }
                  final widgets = snapshot.data ?? [];
                  return Column(children: widgets);
                },
              ),
            ),
        ],
      ),
    );
  }

  Future<Widget> _buildMutualFriendCard(Map<String, dynamic> friend) async {
    final profile = friend['profiles'] as Map<String, dynamic>?;
    if (profile == null) return const SizedBox.shrink();

    final firstName = profile['first_name'] ?? '';
    final lastName = profile['last_name'] ?? '';
    final username = profile['username'] ?? '';
    final bioData = profile['bio'];
    final cities = profile['cities'] as List<dynamic>? ?? [];
    final emojis = profile['emojis'] as List<dynamic>? ?? [];

    String displayName = firstName;
    if (lastName.isNotEmpty && firstName != 'Mutualfriend') {
      displayName = '$firstName $lastName';
    }

    final response =
        await Supabase.instance.client
            .from('profiles')
            .select('bio')
            .eq('user_id', profile['user_id'])
            .single();

    final fetchedBio = response['bio'];

    // Build bio string - handle both string and array cases
    String bioText = '';

    if (fetchedBio != null) {
      if (fetchedBio is List && fetchedBio.isNotEmpty) {
        bioText = fetchedBio.first.toString().trim();
      } else if (fetchedBio is String && fetchedBio.trim().isNotEmpty) {
        bioText = fetchedBio.trim();
      } else {
        bioText = '';
      }
    }

    return GestureDetector(
      onTap: () {
        // Navigate to the friend's profile
        Navigator.push(
          context,
          AppAnimations.slideTransition(
            OthersProfileScreen(friendData: profile),
            begin: const Offset(1.0, 0.0),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          // Add subtle background on tap
        ),
        child: Row(
          children: [
            // Profile Avatar (placeholder)
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF5A5A6B),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Icon(
                Icons.person,
                color: Colors.white.withValues(alpha: 0.7),
                size: 24,
              ),
            ),

            const SizedBox(width: 12),

            // User info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    displayName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  // Username
                  if (username.isNotEmpty)
                    Text(
                      '@$username',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withValues(alpha: 0.7),
                        fontFamily: "Nunito",
                      ),
                    ),
                  // Bio
                  if (bioText.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      bioText,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 13,
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ] else ...[
                    const SizedBox(height: 4),
                    Text(
                      'No bio ',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 14,
                        fontFamily: 'Nunito',
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
