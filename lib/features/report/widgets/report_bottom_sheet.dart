import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import 'dart:io';
import 'dart:async';
import 'package:path/path.dart' as path;
import '../../../core/core.dart';
import '../../../core/theme/report_theme.dart';
import '../../../core/utils/report_data_cache.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/permission_utils.dart';
import '../../../core/services/dynamic_report_visibility_service.dart';
import 'components/animated_report_marker.dart';
import 'components/report_info_card.dart';
import 'components/report_description_section.dart';
import 'components/report_voting_section.dart';
import 'components/report_comments_button.dart';
import 'comments_section.dart';
import '../../profile/screens/others_profile_screen.dart';

// Add this new widget for full-screen image viewing with zoom
class _FullScreenImageViewer extends StatefulWidget {
  final String imageUrl;
  final List<String> allImageUrls;
  final int initialIndex;

  const _FullScreenImageViewer({
    required this.imageUrl,
    required this.allImageUrls,
    required this.initialIndex,
  });

  @override
  State<_FullScreenImageViewer> createState() => _FullScreenImageViewerState();
}

class _FullScreenImageViewerState extends State<_FullScreenImageViewer>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOut));

    _fadeController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _closeViewer() {
    _fadeController.reverse().then((_) {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Opacity(opacity: _fadeAnimation.value, child: child);
      },
      child: Scaffold(
        backgroundColor: Colors.black.withOpacity(0.9),
        body: GestureDetector(
          onTap: _closeViewer,
          child: Stack(
            children: [
              // Blurred background
              Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.black.withOpacity(0.9),
              ),

              // Image viewer
              PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemCount: widget.allImageUrls.length,
                itemBuilder: (context, index) {
                  return Center(
                    child: InteractiveViewer(
                      panEnabled: true,
                      minScale: 0.5,
                      maxScale: 4.0,
                      child: GestureDetector(
                        onTap: () {}, // Prevent closing when tapping on image
                        child: Image.network(
                          widget.allImageUrls[index],
                          fit: BoxFit.contain,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Center(
                              child: CircularProgressIndicator(
                                value:
                                    loadingProgress.expectedTotalBytes != null
                                        ? loadingProgress
                                                .cumulativeBytesLoaded /
                                            loadingProgress.expectedTotalBytes!
                                        : null,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  ReportTheme.accentText,
                                ),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              padding: EdgeInsets.all(UIUtils.spacing20),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.error_outline,
                                    color: Colors.white70,
                                    size: UIUtils.iconSizeLarge,
                                  ),
                                  UIUtils.verticalSpace12,
                                  Text(
                                    'Failed to load image',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),

              // Close button
              Positioned(
                top: MediaQuery.of(context).padding.top + 16,
                right: 16,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _closeViewer,
                    icon: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),

              // Image counter (if multiple images)
              if (widget.allImageUrls.length > 1)
                Positioned(
                  bottom: MediaQuery.of(context).padding.bottom + 32,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${_currentIndex + 1} of ${widget.allImageUrls.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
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
}

class ReportBottomSheet extends StatefulWidget {
  final Map<String, dynamic> report;
  final VoidCallback? onReportUpdated;
  final VoidCallback? onReportDeleted;

  const ReportBottomSheet({
    super.key,
    required this.report,
    this.onReportUpdated,
    this.onReportDeleted,
  });

  @override
  State<ReportBottomSheet> createState() => _ReportBottomSheetState();
}

class _ReportBottomSheetState extends State<ReportBottomSheet>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;

  // Menu dropdown animation controller
  late AnimationController _menuAnimationController;
  late Animation<double> _menuSlideAnimation;
  late Animation<double> _menuFadeAnimation;

  String _creatorUsername = '';
  List<String> _mediaUrls = [];
  Map<String, dynamic> _votingData = {'agree_count': 0, 'disagree_count': 0};
  String _relationshipStatus = 'Loading...';
  bool _isCurrentUserReport = false;
  bool _isMenuOpen = false;
  bool _isVisibleDueToUpvotes = false;
  List<Map<String, dynamic>> _friendUpvoters = [];

  bool _showCreatorDetails =
      false; // Toggle between creator and agreed by details

  // Simple cache to avoid repeated database calls
  static final Map<String, bool> _friendshipCache = {};
  static final Map<String, List<Map<String, dynamic>>> _upvotersCache = {};

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: ReportTheme.slideAnimationDuration,
      vsync: this,
    );

    _slideAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: ReportTheme.slideAnimationCurve,
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: ReportTheme.fadeAnimationCurve,
      ),
    );

    // Initialize menu animation controller
    _menuAnimationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _menuSlideAnimation = Tween<double>(begin: -1.0, end: 0.0).animate(
      CurvedAnimation(parent: _menuAnimationController, curve: Curves.easeOut),
    );

    _menuFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _menuAnimationController, curve: Curves.easeOut),
    );

    _animationController.forward();
    _checkIfCurrentUserReport();
    _initializeBasicData();
    _loadReportDataWithCaching();
  }

  void _checkIfCurrentUserReport() {
    final currentUser = Supabase.instance.client.auth.currentUser;
    final reportUserId = widget.report['user_id'];

    setState(() {
      _isCurrentUserReport =
          currentUser != null && currentUser.id == reportUserId;
    });
  }

  void _initializeBasicData() {
    // Initialize basic data to show immediately
    final currentUser = Supabase.instance.client.auth.currentUser;
    final reportUserId = widget.report['user_id'];

    if (currentUser?.id == reportUserId) {
      // User's own report
      setState(() {
        _creatorUsername = 'You';
        _relationshipStatus = 'You';
      });
    } else {
      // Initialize with placeholder that will be updated
      setState(() {
        _creatorUsername = 'Loading...';
        _relationshipStatus = '';
      });
    }
  }

  Future<void> _loadReportDataWithCaching() async {
    // First, quickly check upvote visibility to determine what to show
    await _checkUpvoteVisibility();

    // Load other data in parallel, but don't wait for all to complete before showing UI
    unawaited(_loadMediaUrls());
    unawaited(_loadVotingData());

    // Always load creator data for toggle functionality, even if showing agreed by initially
    await Future.wait([_loadCreatorUsername(), _loadRelationshipStatus()]);

    if (mounted) {
      // Pick which card leads based on who is closer to the current user.
      _determineDefaultView();
      setState(() {});
    }
  }

  /// Scores a relationship string by proximity.
  /// Lower = closer: 0 = self, 1 = direct friend, 2 = friend of a friend, 3 = no relation.
  static int _relationshipScore(String status) {
    if (status == 'Myself' || status == 'You') return 0;
    if (status == 'My friend') return 1;
    if (status.contains("'s circle") || status.contains('circle')) return 2;
    return 3; // 'No relation', 'Unknown', etc.
  }

  /// After all data is available, set `_showCreatorDetails` so the card with
  /// the closer connection to the current user is shown first.
  void _determineDefaultView() {
    final hasAgreedByData = _isVisibleDueToUpvotes && _friendUpvoters.isNotEmpty;
    if (!hasAgreedByData) {
      // Only creator card available — nothing to decide.
      return;
    }

    final creatorScore = _relationshipScore(_relationshipStatus);
    final bestUpvoterScore = _friendUpvoters
        .map((u) => _relationshipScore(u['relationship'] as String? ?? 'Unknown'))
        .reduce((a, b) => a < b ? a : b);

    // Show "Created by" first only if the creator is strictly closer.
    // Ties favour "Agreed by" (current default behaviour).
    _showCreatorDetails = creatorScore < bestUpvoterScore;
  }

  Future<void> _loadCreatorUsername() async {
    final userId = widget.report['user_id'];
    if (userId != null) {
      final username = await ReportDataCache.loadCreatorUsername(userId);
      if (mounted) {
        setState(() {
          _creatorUsername = username;
        });
      }
    }
  }

  Future<void> _loadMediaUrls() async {
    final reportId = widget.report['id']?.toString() ?? '';
    final mediaData = widget.report['media_urls'];

    final urls = await ReportDataCache.loadMediaUrls(reportId, mediaData);
    if (mounted) {
      setState(() {
        _mediaUrls = urls;
      });

      // Preload images in background (non-blocking)
      if (urls.isNotEmpty) {
        unawaited(
          ReportDataCache.preloadImages(urls, context, maxConcurrent: 2),
        );
      }
    }
  }

  Future<void> _loadVotingData() async {
    final reportId = widget.report['id']?.toString() ?? '';
    final agreed = widget.report['agreed'];
    final disagreed = widget.report['disagreed'];

    final votingData = await ReportDataCache.loadVotingData(
      reportId,
      agreed,
      disagreed,
    );
    if (mounted) {
      setState(() {
        _votingData = votingData;
      });
    }
  }

  Future<void> _loadRelationshipStatus() async {
    try {
      final currentUser = Supabase.instance.client.auth.currentUser;
      final reportUserId = widget.report['user_id'];

      if (currentUser == null || reportUserId == null) {
        if (mounted) {
          setState(() {
            _relationshipStatus = 'Unknown';
          });
        }
        return;
      }

      final relationshipStatus = await RelationsService.getDisplayRelation(
        currentUser.id,
        reportUserId,
      );

      if (mounted) {
        setState(() {
          _relationshipStatus = relationshipStatus;
        });
      }
    } catch (e) {
      AppLogger.warning('Failed to load relationship status: $e');
      if (mounted) {
        setState(() {
          _relationshipStatus = 'Unknown';
        });
      }
    }
  }

  Future<void> _checkUpvoteVisibility() async {
    try {
      final currentUser = Supabase.instance.client.auth.currentUser;
      final reportId = widget.report['id']?.toString();
      final reportUserId = widget.report['user_id'];

      if (currentUser == null || reportId == null || reportUserId == null) {
        if (mounted) {
          setState(() {});
        }
        return;
      }

      // Quick optimization: if current user is the report creator, skip upvote check
      if (currentUser.id == reportUserId) {
        if (mounted) {
          setState(() {});
        }
        return;
      }

      // Optimized approach: Check friendship with creator and get upvoters in parallel
      // Use caching to avoid repeated database calls
      final friendshipKey = '${currentUser.id}_$reportUserId';
      final upvotersKey = '${reportId}_${currentUser.id}';

      final futures = await Future.wait([
        _getCachedFriendshipStatus(currentUser.id, reportUserId, friendshipKey),
        _getCachedUpvoters(reportId, currentUser.id, upvotersKey),
      ]);

      final isFriendsWithCreator = futures[0] as bool;
      final upvoters = futures[1] as List<Map<String, dynamic>>;

      // Report is visible due to upvotes if:
      // 1. There are upvoters AND
      // 2. User is NOT friends with creator (otherwise it's visible due to friendship)
      final isUpvoteVisible = upvoters.isNotEmpty && !isFriendsWithCreator;

      if (mounted) {
        // Sort upvoters so the closest connection (direct friend) leads.
        upvoters.sort(
          (a, b) => _relationshipScore(a['relationship'] as String? ?? 'Unknown')
              .compareTo(_relationshipScore(b['relationship'] as String? ?? 'Unknown')),
        );
        setState(() {
          _isVisibleDueToUpvotes = isUpvoteVisible;
          _friendUpvoters = upvoters;
        });
      }
    } catch (e) {
      AppLogger.warning('Failed to check upvote visibility: $e');
      // Mark check as complete even on error
      if (mounted) {
        setState(() {});
      }
    }
  }

  Future<bool> _getCachedFriendshipStatus(
    String userId,
    String creatorId,
    String cacheKey,
  ) async {
    // Check cache first
    if (_friendshipCache.containsKey(cacheKey)) {
      return _friendshipCache[cacheKey]!;
    }

    try {
      final supabase = Supabase.instance.client;

      final friendship =
          await supabase
              .from('friends')
              .select('id')
              .eq('user_id', userId)
              .eq('friend_id', creatorId)
              .maybeSingle();

      final isFriends = friendship != null;

      // Cache the result
      _friendshipCache[cacheKey] = isFriends;

      return isFriends;
    } catch (e) {
      AppLogger.warning('Failed to check friendship with creator: $e');
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> _getCachedUpvoters(
    String reportId,
    String userId,
    String cacheKey,
  ) async {
    // Check cache first
    if (_upvotersCache.containsKey(cacheKey)) {
      return _upvotersCache[cacheKey]!;
    }

    try {
      final upvoters =
          await DynamicReportVisibilityService.getFriendUpvotersForReport(
            reportId,
            userId,
          );

      // Cache the result
      _upvotersCache[cacheKey] = upvoters;

      return upvoters;
    } catch (e) {
      AppLogger.warning('Failed to get upvoters: $e');
      return [];
    }
  }

  void _toggleCreatorDetails() {
    setState(() {
      _showCreatorDetails = !_showCreatorDetails;
    });
  }

  Widget _buildCreatorOrUpvotersCard() {
    // Determine what to show based on visibility and toggle state
    final hasAgreedByData =
        _isVisibleDueToUpvotes && _friendUpvoters.isNotEmpty;
    final shouldShowCreatorDetails = _showCreatorDetails || !hasAgreedByData;

    if (shouldShowCreatorDetails) {
      // Show "Created by" card
      final title = 'Created by';
      final primaryText =
          _creatorUsername.isEmpty ? 'Loading...' : _creatorUsername;
      final secondaryText =
          _relationshipStatus == 'Loading...' ? '' : _relationshipStatus;

      return ReportInfoCard(
        title: title,
        primaryText: primaryText,
        secondaryText: secondaryText,
        onTap:
            _creatorUsername.isNotEmpty && _creatorUsername != 'Loading...'
                ? _navigateToCreatorProfile
                : null,
        showEyeButton:
            hasAgreedByData, // Show eye button only if we have agreed by data to toggle to
        onEyeButtonTap: hasAgreedByData ? _toggleCreatorDetails : null,
      );
    } else {
      // Show "Agreed by" card with eye button to reveal creator
      return _buildAgreedByCard();
    }
  }

  Widget _buildAgreedByCard() {
    if (_friendUpvoters.isEmpty) {
      return const SizedBox.shrink();
    }

    String primaryText;
    String? secondaryText;
    VoidCallback? onTap;

    if (_friendUpvoters.length == 1) {
      // Single upvoter - show their name
      final upvoter = _friendUpvoters.first;
      final firstName = upvoter['first_name'] ?? '';
      final lastName = upvoter['last_name'] ?? '';
      primaryText =
          firstName.isNotEmpty
              ? '$firstName $lastName'.trim()
              : upvoter['username'] ?? 'Unknown';
      secondaryText = upvoter['relationship'] ?? '';
      onTap = () => _navigateToUpvoterProfile(upvoter['user_id']);
    } else {
      // Multiple upvoters - show first name with "+ X more" style
      final firstUpvoter = _friendUpvoters.first;
      final firstName = firstUpvoter['first_name'] ?? '';
      final lastName = firstUpvoter['last_name'] ?? '';
      final firstUpvoterName =
          firstName.isNotEmpty
              ? '$firstName $lastName'.trim()
              : firstUpvoter['username'] ?? 'Unknown';
      final remainingCount = _friendUpvoters.length - 1;
      primaryText = '$firstUpvoterName + $remainingCount more';

      // Aggregate relationship display for multiple upvoters
      final relationships =
          _friendUpvoters
              .map((upvoter) => upvoter['relationship'] as String? ?? 'Unknown')
              .toSet();
      if (relationships.length == 1) {
        // All upvoters have the same relationship
        secondaryText = relationships.first;
      } else {
        // Mixed relationships - show generic text
        final directFriends =
            _friendUpvoters
                .where((u) => u['relationship'] == 'My friend')
                .length;
        final circleMembers = _friendUpvoters.length - directFriends;

        if (directFriends > 0 && circleMembers > 0) {
          secondaryText = 'Your friends & circle';
        } else if (directFriends > 0) {
          secondaryText = 'Your friends';
        } else {
          secondaryText = 'Your circle';
        }
      }
      onTap = () => _showUpvotersDialog();
    }

    return ReportInfoCard(
      title: 'Agreed by',
      primaryText: primaryText,
      secondaryText: secondaryText,
      onTap: onTap,
      showEyeButton:
          true, // Always show eye button in agreed by card to reveal creator
      onEyeButtonTap: _toggleCreatorDetails,
    );
  }

  void _showUpvotersDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: const Color(0xFF3F3F4A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Container(
            constraints: const BoxConstraints(maxHeight: 400),
            padding: EdgeInsets.all(UIUtils.spacing20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Agreed by',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Nunito',
                  ),
                ),
                const SizedBox(height: 16),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: _friendUpvoters.length,
                    itemBuilder: (context, index) {
                      final upvoter = _friendUpvoters[index];
                      final firstName = upvoter['first_name'] ?? '';
                      final lastName = upvoter['last_name'] ?? '';
                      final displayName =
                          firstName.isNotEmpty
                              ? '$firstName $lastName'.trim()
                              : upvoter['username'] ?? 'Unknown';
                      final relationship = upvoter['relationship'] ?? '';

                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFF5A5A6B),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        title: Text(
                          displayName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Nunito',
                          ),
                        ),
                        subtitle:
                            relationship.isNotEmpty
                                ? Text(
                                  relationship,
                                  style: const TextStyle(
                                    color: Color(0xFF9E9E9E),
                                    fontSize: 12,
                                    fontFamily: 'Nunito',
                                  ),
                                )
                                : null,
                        onTap: () {
                          Navigator.of(context).pop();
                          _navigateToUpvoterProfile(upvoter['user_id']);
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text(
                      'Close',
                      style: TextStyle(
                        color: Color(0xFFe3ceff),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _navigateToUpvoterProfile(String userId) async {
    try {
      AppLogger.info('Navigating to upvoter profile: $userId');

      // Fetch the user's profile data
      final supabase = Supabase.instance.client;
      final profileResponse =
          await supabase
              .from('profiles')
              .select('*')
              .eq('user_id', userId)
              .maybeSingle();

      if (profileResponse == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('User profile not found'),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      AppLogger.success('Successfully fetched upvoter profile data');

      // Navigate to OthersProfileScreen
      if (mounted) {
        Navigator.push(
          context,
          AppAnimations.fadeSlideTransition(
            OthersProfileScreen(friendData: profileResponse),
            begin: const Offset(0.3, 0.0),
          ),
        );
      }
    } catch (e) {
      AppLogger.error('Error navigating to upvoter profile: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load user profile: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showComments() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder:
          (context) =>
              CommentsSection(reportId: widget.report['id']?.toString() ?? ''),
    );
  }

  // Add method to show full-screen image viewer
  void _showFullScreenImage(String imageUrl, int index) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierDismissible: true,
        pageBuilder: (context, animation, secondaryAnimation) {
          return _FullScreenImageViewer(
            imageUrl: imageUrl,
            allImageUrls: _mediaUrls,
            initialIndex: index,
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  Future<void> _navigateToCreatorProfile() async {
    try {
      final reportUserId = widget.report['user_id'];
      if (reportUserId == null) {
        AppLogger.warning('Report user ID is null, cannot navigate to profile');
        return;
      }

      // Check if this is the current user's own report
      final currentUser = Supabase.instance.client.auth.currentUser;
      if (currentUser != null && currentUser.id == reportUserId) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'This is your own report. Use the Profile tab to view your profile.',
            ),
            backgroundColor: Color(0xFF2196F3),
          ),
        );
        return;
      }

      AppLogger.info('Fetching profile data for user: $reportUserId');

      // Fetch the creator's profile data from database
      final supabase = Supabase.instance.client;
      final profileResponse =
          await supabase
              .from('profiles')
              .select('*')
              .eq('user_id', reportUserId)
              .maybeSingle();

      if (profileResponse == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Creator profile not found'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      AppLogger.info('Successfully fetched profile data');

      // Navigate to OthersProfileScreen with the profile data
      Navigator.push(
        context,
        AppAnimations.fadeSlideTransition(
          OthersProfileScreen(friendData: profileResponse),
          begin: const Offset(0.3, 0.0),
        ),
      );
    } catch (e) {
      AppLogger.error('Error navigating to creator profile: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to load creator profile: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _editReport() async {
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => _EditReportDialog(
            initialDescription: widget.report['description']?.toString() ?? '',
            initialMediaUrls: List<String>.from(
              (widget.report['media_urls'] as List?)?.cast<String>() ?? [],
            ),
            reportId: widget.report['id']?.toString() ?? '',
          ),
    );

    if (result != null && result['success'] == true) {
      AppLogger.info('Report updated successfully, refreshing data');

      // Update the widget's report data with the new values
      widget.report['description'] = result['description'];
      widget.report['media_urls'] = result['media_urls'];

      // Clear cache and reload data
      ReportDataCache.clearAllCaches();
      await _loadReportDataWithCaching();

      // Notify parent
      widget.onReportUpdated?.call();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Report updated successfully'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
    }
  }

  Future<void> _deleteReport() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => _DeleteConfirmationDialog(),
    );

    if (confirmed == true) {
      await _performDeleteReport();
    }
  }

  Future<void> _performDeleteReport() async {
    try {
      // Show loading overlay
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => _LoadingDialog(message: 'Deleting report...'),
      );

      final supabase = Supabase.instance.client;
      final reportId = widget.report['id']?.toString();

      if (reportId == null) {
        throw Exception('Report ID is missing');
      }

      AppLogger.info('Starting deletion process for report ID: $reportId');

      // First verify the report exists and user has permission
      final reportCheck =
          await supabase
              .from('reports')
              .select('id, user_id, media_urls')
              .eq('id', reportId)
              .maybeSingle();

      if (reportCheck == null) {
        throw Exception('Report not found');
      }

      final currentUser = supabase.auth.currentUser;
      if (currentUser == null || reportCheck['user_id'] != currentUser.id) {
        throw Exception('Not authorized to delete this report');
      }

      AppLogger.info(
        'Report found and user authorized, proceeding with deletion',
      );

      // Delete media files from storage first
      final mediaUrls = reportCheck['media_urls'];
      if (mediaUrls is List && mediaUrls.isNotEmpty) {
        AppLogger.info('Deleting ${mediaUrls.length} media files from storage');
        for (final mediaUrl in mediaUrls) {
          if (mediaUrl is String && mediaUrl.isNotEmpty) {
            try {
              final uri = Uri.parse(mediaUrl);
              final fileName = uri.pathSegments.last;
              await supabase.storage.from('report-media-files').remove([
                fileName,
              ]);
              AppLogger.info('Successfully deleted media file: $fileName');
            } catch (e) {
              AppLogger.warning('Failed to delete media file $mediaUrl: $e');
              // Continue with other files even if one fails
            }
          }
        }
      }

      // Delete report votes (this should cascade or be handled first)
      AppLogger.info('Deleting votes for report $reportId');
      try {
        final voteDeleteResult =
            await supabase
                .from('report_votes')
                .delete()
                .eq('report_id', reportId)
                .select(); // Add select to see what was deleted

        AppLogger.info('Vote deletion result: $voteDeleteResult');
        AppLogger.info('Deleted ${voteDeleteResult.length} vote(s)');
      } on PostgrestException catch (e) {
        AppLogger.error(
          'PostgrestException during vote deletion: ${e.message}',
        );
        AppLogger.error('Vote deletion error code: ${e.code}');
        AppLogger.error('Vote deletion error details: ${e.details}');
        throw Exception(
          'Failed to delete votes: ${e.message} (Code: ${e.code})',
        );
      } catch (e) {
        AppLogger.error('Generic error during vote deletion: $e');
        rethrow;
      }

      // Delete the report
      AppLogger.info('Deleting report from database');
      try {
        final reportDeleteResult =
            await supabase
                .from('reports')
                .delete()
                .eq('id', reportId)
                .select(); // Add select to see what was deleted

        AppLogger.info('Report deletion result: $reportDeleteResult');

        if (reportDeleteResult.isEmpty) {
          throw Exception(
            'No report was deleted. This could indicate a permissions issue or the report doesn\'t exist.',
          );
        }

        AppLogger.info(
          'Database deletion confirmed: ${reportDeleteResult.length} report(s) deleted',
        );
      } on PostgrestException catch (e) {
        AppLogger.error(
          'PostgrestException during report deletion: ${e.message}',
        );
        AppLogger.error('Report deletion error code: ${e.code}');
        AppLogger.error('Report deletion error details: ${e.details}');
        throw Exception(
          'Failed to delete report: ${e.message} (Code: ${e.code})',
        );
      } catch (e) {
        AppLogger.error('Generic error during report deletion: $e');
        rethrow;
      }

      // Verify the report was actually deleted
      final verifyDelete =
          await supabase
              .from('reports')
              .select('id')
              .eq('id', reportId)
              .maybeSingle();

      if (verifyDelete != null) {
        throw Exception(
          'Report deletion verification failed - report still exists',
        );
      }

      AppLogger.info('Report deleted successfully and verified');

      if (mounted) {
        // Close loading dialog
        Navigator.of(context).pop();
        // Close bottom sheet
        Navigator.of(context).pop();

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Report deleted successfully'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );

        // Notify parent about deletion
        widget.onReportDeleted?.call();
      }
    } catch (e) {
      AppLogger.error('Failed to delete report: $e');

      if (mounted) {
        // Close loading dialog if it's open
        Navigator.of(context).pop();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to delete report: ${e.toString()}'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            duration: const Duration(seconds: 4),
          ),
        );
      }
    }
  }

  void _toggleMenu() {
    setState(() {
      _isMenuOpen = !_isMenuOpen;
    });

    if (_isMenuOpen) {
      _menuAnimationController.forward();
    } else {
      _menuAnimationController.reverse();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _menuAnimationController.dispose();

    // Clear cache periodically to prevent memory leaks
    // Only clear if cache gets too large
    if (_friendshipCache.length > 100) {
      _friendshipCache.clear();
    }
    if (_upvotersCache.length > 50) {
      _upvotersCache.clear();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            0,
            MediaQuery.of(context).size.height * _slideAnimation.value,
          ),
          child: Opacity(opacity: _fadeAnimation.value, child: child),
        );
      },
      child: Container(
        height: ReportTheme.getBottomSheetHeight(context),
        width: ReportTheme.getBottomSheetWidth(context),
        decoration: BoxDecoration(
          color: ReportTheme.bottomSheetBackground,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(ReportTheme.bottomSheetRadius),
            topRight: Radius.circular(ReportTheme.bottomSheetRadius),
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              children: [
                UIUtils.verticalSpace(10),
                Container(
                  height: 3,
                  color: ReportTheme.handleBarColor,
                  width: ReportTheme.getHandleBarWidth(context),
                ),
                UIUtils.verticalSpace20,
                Container(
                  height: ReportTheme.getContainerHeight(context),
                  width: ReportTheme.getContainerWidth(context),
                  decoration: BoxDecoration(
                    color: ReportTheme.bottomSheetContainer,
                    borderRadius: BorderRadius.circular(
                      ReportTheme.containerRadius,
                    ),
                  ),
                  child: Padding(
                    padding: ReportTheme.bottomSheetPadding,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          UIUtils.verticalSpace24,
                          // Animated report marker
                          const AnimatedReportMarker(),
                          Text(
                            'Report information',
                            style: ReportTheme.titleStyle,
                          ),
                          UIUtils.verticalSpace20,
                          // Info cards row
                          Row(
                            children: [
                              ReportInfoCard(
                                title: 'Created on',
                                primaryText: DateFormatter.formatDate(
                                  widget.report['created_at'],
                                ),
                                secondaryText: DateFormatter.formatTime(
                                  widget.report['created_at'],
                                ),
                              ),
                              UIUtils.horizontalSpace12,
                              _buildCreatorOrUpvotersCard(),
                            ],
                          ),
                          UIUtils.verticalSpace24,
                          // Description section
                          ReportDescriptionSection(
                            description:
                                widget.report['description']?.toString() ?? '',
                          ),
                          UIUtils.verticalSpace16,
                          // Media grid with tap functionality
                          _TappableReportMediaGrid(
                            mediaUrls: _mediaUrls,
                            onImageTap: _showFullScreenImage,
                          ),
                          UIUtils.verticalSpace8,
                          // Voting section
                          ReportVotingSection(
                            reportId: widget.report['id']?.toString() ?? '',
                            agreeCount: _votingData['agree_count'] ?? 0,
                            disagreeCount: _votingData['disagree_count'] ?? 0,
                            onVoteUpdated: () {
                              // Refresh voting data when vote is updated
                              _loadVotingData();
                            },
                          ),
                          UIUtils.verticalSpace12,

                          // Comments button
                          ReportCommentsButton(
                            onPressed: () => _showComments(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // Menu button with dropdown (only for current user's reports)
            if (_isCurrentUserReport) ...[
              Positioned(
                top: 50,
                left: 35,
                child: _AnimatedDropdownMenu(
                  isMenuOpen: _isMenuOpen,
                  menuSlideAnimation: _menuSlideAnimation,
                  menuFadeAnimation: _menuFadeAnimation,
                  onMenuToggle: _toggleMenu,
                  onEdit: _editReport,
                  onDelete: _deleteReport,
                ),
              ),
            ],
            // Close button
            Positioned(
              top: 50,
              right: 35,
              child: _ActionButton(
                icon: Icons.close_rounded,
                color: ReportTheme.primaryText,
                backgroundColor: ReportTheme.closeButtonBackground,
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color? backgroundColor;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    required this.color,
    this.backgroundColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ReportTheme.closeButtonSize,
      width: ReportTheme.closeButtonSize,
      decoration: BoxDecoration(
        color: backgroundColor ?? color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(ReportTheme.closeButtonRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: color, size: ReportTheme.closeIconSize),
      ),
    );
  }
}

class _LoadingDialog extends StatelessWidget {
  final String message;

  const _LoadingDialog({required this.message});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(UIUtils.spacing24),
        decoration: BoxDecoration(
          color: ReportTheme.bottomSheetContainer,
          borderRadius: BorderRadius.circular(ReportTheme.containerRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(ReportTheme.accentText),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: ReportTheme.descriptionBodyStyle.copyWith(
                color: ReportTheme.primaryText,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DeleteConfirmationDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ReportTheme.containerRadius),
      ),
      child: Container(
        padding: EdgeInsets.all(UIUtils.spacing24),
        decoration: BoxDecoration(
          color: ReportTheme.bottomSheetContainer,
          borderRadius: BorderRadius.circular(ReportTheme.containerRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: ReportTheme.disagreeColor.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.delete_outline,
                color: ReportTheme.disagreeColor,
                size: 32,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Delete Report',
              style: ReportTheme.titleStyle.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: ReportTheme.primaryText,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Are you sure you want to delete this report? This action cannot be undone and all media will be permanently removed.',
              textAlign: TextAlign.center,
              style: ReportTheme.descriptionBodyStyle.copyWith(
                color: ReportTheme.secondaryText,
                fontSize: 14,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      backgroundColor: ReportTheme.cardBackground,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          ReportTheme.buttonRadius,
                        ),
                        side: BorderSide(color: ReportTheme.cardBorder),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: ReportTheme.votingButtonStyle.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: ReportTheme.secondaryText,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ReportTheme.disagreeColor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          ReportTheme.buttonRadius,
                        ),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Delete',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EditReportDialog extends StatefulWidget {
  final String initialDescription;
  final List<String> initialMediaUrls;
  final String reportId;

  const _EditReportDialog({
    required this.initialDescription,
    required this.initialMediaUrls,
    required this.reportId,
  });

  @override
  State<_EditReportDialog> createState() => _EditReportDialogState();
}

class _EditReportDialogState extends State<_EditReportDialog> {
  late TextEditingController _descriptionController;
  List<String> _currentMediaUrls = [];
  final List<XFile> _newImages = [];
  final List<String> _imagesToRemove = [];
  bool _isSubmitting = false;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _descriptionController = TextEditingController(
      text: widget.initialDescription,
    );
    _currentMediaUrls = List<String>.from(widget.initialMediaUrls);
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImages() async {
    // Check current total image count (existing + new)
    final currentTotal = _currentMediaUrls.length + _newImages.length;
    final maxImages = 4;
    final remainingSlots = maxImages - currentTotal;

    if (remainingSlots <= 0) {
      _showError('Maximum of $maxImages images allowed');
      return;
    }

    final hasPermission = await PermissionUtils.requestMediaPermission(context);
    if (!hasPermission) return;

    try {
      final picked = await _picker.pickMultiImage();
      if (picked.isNotEmpty) {
        // Only take as many images as we have remaining slots
        final imagesToAdd = picked.take(remainingSlots).toList();

        setState(() {
          _newImages.addAll(imagesToAdd);
        });

        // Show warning if user tried to pick more than allowed
        if (picked.length > remainingSlots) {
          _showError(
            'Only $remainingSlots more image(s) allowed (maximum $maxImages total)',
          );
        }
      }
    } catch (e) {
      _showError('Error picking images: $e');
    }
  }

  void _removeExistingImage(String url) {
    setState(() {
      _currentMediaUrls.remove(url);
      _imagesToRemove.add(url);
    });
  }

  void _removeNewImage(int index) {
    setState(() {
      _newImages.removeAt(index);
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Future<List<String>> _uploadNewImages() async {
    if (_newImages.isEmpty) {
      AppLogger.info('No new images to upload');
      return [];
    }

    final supabase = Supabase.instance.client;
    final List<String> urls = [];

    AppLogger.info('Starting upload of ${_newImages.length} images');

    for (int i = 0; i < _newImages.length; i++) {
      final image = _newImages[i];
      try {
        AppLogger.info(
          'Uploading image ${i + 1}/${_newImages.length}: ${image.name}',
        );

        final fileBytes = await image.readAsBytes();
        final fileName = '${const Uuid().v4()}${path.extension(image.path)}';

        AppLogger.info('Generated filename: $fileName');
        AppLogger.info('File size: ${fileBytes.length} bytes');

        // Upload the file
        final uploadResult = await supabase.storage
            .from('report-media-files')
            .uploadBinary(
              fileName,
              fileBytes,
              fileOptions: const FileOptions(contentType: 'image/png'),
            );

        AppLogger.info('Upload result for $fileName: $uploadResult');

        // Get the public URL
        final publicUrl = supabase.storage
            .from('report-media-files')
            .getPublicUrl(fileName);

        AppLogger.info('Generated public URL: $publicUrl');
        urls.add(publicUrl);

        AppLogger.info('Successfully uploaded image ${i + 1}: $fileName');
      } catch (e, stackTrace) {
        AppLogger.error('Error uploading image ${image.name}: $e');
        AppLogger.error('Upload stack trace: $stackTrace');
        throw Exception('Failed to upload image ${image.name}: $e');
      }
    }

    AppLogger.info('Successfully uploaded all ${urls.length} images');
    return urls;
  }

  Future<void> _deleteRemovedImages() async {
    if (_imagesToRemove.isEmpty) {
      AppLogger.info('No images to delete');
      return;
    }

    final supabase = Supabase.instance.client;
    AppLogger.info('Starting deletion of ${_imagesToRemove.length} images');

    for (int i = 0; i < _imagesToRemove.length; i++) {
      final imageUrl = _imagesToRemove[i];
      try {
        AppLogger.info(
          'Deleting image ${i + 1}/${_imagesToRemove.length}: $imageUrl',
        );

        final uri = Uri.parse(imageUrl);
        final fileName = uri.pathSegments.last;

        AppLogger.info('Extracted filename: $fileName');

        final deleteResult = await supabase.storage
            .from('report-media-files')
            .remove([fileName]);

        AppLogger.info('Delete result for $fileName: $deleteResult');
        AppLogger.info('Successfully deleted image: $fileName');
      } catch (e, stackTrace) {
        AppLogger.warning('Failed to delete removed image $imageUrl: $e');
        AppLogger.warning('Delete stack trace: $stackTrace');
        // Continue with other images even if one fails
      }
    }

    AppLogger.info('Completed deletion process for removed images');
  }

  Future<void> _updateReport() async {
    if (_isSubmitting) return;

    final description = _descriptionController.text.trim();
    if (description.isEmpty) {
      _showError('Description cannot be empty');
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      final supabase = Supabase.instance.client;

      // First verify the report exists and user has permission
      AppLogger.info('Verifying report ${widget.reportId} for update');
      final reportCheck =
          await supabase
              .from('reports')
              .select('id, user_id, description, media_urls')
              .eq('id', widget.reportId)
              .maybeSingle();

      if (reportCheck == null) {
        throw Exception('Report not found');
      }

      final currentUser = supabase.auth.currentUser;
      if (currentUser == null || reportCheck['user_id'] != currentUser.id) {
        throw Exception('Not authorized to edit this report');
      }

      AppLogger.info('Report verified, proceeding with update');
      AppLogger.info('Current description: ${reportCheck['description']}');
      AppLogger.info('New description: $description');
      AppLogger.info('Current media URLs: ${reportCheck['media_urls']}');
      AppLogger.info('New images to upload: ${_newImages.length}');
      AppLogger.info('Images to remove: ${_imagesToRemove.length}');

      // Upload new images first
      AppLogger.info('Starting image upload process');
      final newImageUrls = await _uploadNewImages();
      AppLogger.info('Successfully uploaded ${newImageUrls.length} new images');

      // Delete removed images from storage
      AppLogger.info('Starting image deletion process');
      await _deleteRemovedImages();
      AppLogger.info('Successfully deleted removed images');

      // Combine current and new image URLs
      final allMediaUrls = [..._currentMediaUrls, ...newImageUrls];
      AppLogger.info('Final media URLs: $allMediaUrls');

      // Update the report in database
      AppLogger.info('Updating report in database');
      final updateData = {
        'description': description,
        'media_urls': allMediaUrls,
      };

      try {
        final updateResult =
            await supabase
                .from('reports')
                .update(updateData)
                .eq('id', widget.reportId)
                .select(); // Add select() to get returned data

        AppLogger.info('Update result: $updateResult');

        if (updateResult.isEmpty) {
          throw Exception(
            'No rows were updated. This could indicate a permissions issue or the report doesn\'t exist.',
          );
        }

        AppLogger.info(
          'Database update confirmed: ${updateResult.length} row(s) updated',
        );
      } on PostgrestException catch (e) {
        AppLogger.error('PostgrestException during update: ${e.message}');
        AppLogger.error('Error code: ${e.code}');
        AppLogger.error('Error details: ${e.details}');
        throw Exception('Database error: ${e.message} (Code: ${e.code})');
      } catch (e) {
        AppLogger.error('Generic error during update: $e');
        rethrow;
      }

      // Verify the update was successful
      final verifyUpdate =
          await supabase
              .from('reports')
              .select('description, media_urls')
              .eq('id', widget.reportId)
              .single();

      AppLogger.info('Verification result: $verifyUpdate');

      if (verifyUpdate['description'] != description) {
        throw Exception('Description update verification failed');
      }

      AppLogger.info('Report updated successfully and verified');

      // Return success result with updated data
      Navigator.of(context).pop({
        'success': true,
        'description': description,
        'media_urls': allMediaUrls,
      });
    } catch (e, stackTrace) {
      AppLogger.error('Failed to update report: $e');
      AppLogger.error('Stack trace: $stackTrace');
      _showError('Failed to update report: ${e.toString()}');
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ReportTheme.containerRadius),
      ),
      child: Container(
        width: UIUtils.dialogWidth,
        constraints: BoxConstraints(maxHeight: UIUtils.dialogMaxHeight),
        decoration: BoxDecoration(
          color: ReportTheme.bottomSheetContainer,
          borderRadius: BorderRadius.circular(ReportTheme.containerRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(UIUtils.spacing20),
              decoration: BoxDecoration(
                color: ReportTheme.accentText.withOpacity(0.1),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(ReportTheme.containerRadius),
                  topRight: Radius.circular(ReportTheme.containerRadius),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: ReportTheme.accentText,
                      borderRadius: BorderRadius.circular(
                        ReportTheme.cardRadius,
                      ),
                    ),
                    child: const Icon(
                      Icons.edit,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Edit Report',
                    style: ReportTheme.titleStyle.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: ReportTheme.primaryText,
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Flexible(
              child: Padding(
                padding: EdgeInsets.all(UIUtils.spacing20),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Description field
                      Text(
                        'Description',
                        style: ReportTheme.cardTitleStyle.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: ReportTheme.primaryText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _descriptionController,
                        maxLines: 4,
                        style: ReportTheme.descriptionBodyStyle.copyWith(
                          color: ReportTheme.primaryText,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Enter report description...',
                          hintStyle: ReportTheme.descriptionBodyStyle.copyWith(
                            color: ReportTheme.secondaryText,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              ReportTheme.cardRadius,
                            ),
                            borderSide: BorderSide(
                              color: ReportTheme.cardBorder,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              ReportTheme.cardRadius,
                            ),
                            borderSide: BorderSide(
                              color: ReportTheme.cardBorder,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              ReportTheme.cardRadius,
                            ),
                            borderSide: BorderSide(
                              color: ReportTheme.accentText,
                            ),
                          ),
                          filled: true,
                          fillColor: ReportTheme.cardBackground,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Current images
                      if (_currentMediaUrls.isNotEmpty) ...[
                        Text(
                          'Current Images',
                          style: ReportTheme.cardTitleStyle.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: ReportTheme.primaryText,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children:
                              _currentMediaUrls
                                  .map(
                                    (url) => _ImageTile(
                                      imageProvider: NetworkImage(url),
                                      onRemove: () => _removeExistingImage(url),
                                    ),
                                  )
                                  .toList(),
                        ),
                        const SizedBox(height: 16),
                      ],

                      // New images
                      if (_newImages.isNotEmpty) ...[
                        Text(
                          'New Images',
                          style: ReportTheme.cardTitleStyle.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: ReportTheme.primaryText,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children:
                              _newImages.asMap().entries.map((entry) {
                                final index = entry.key;
                                final image = entry.value;
                                return _ImageTile(
                                  imageProvider: FileImage(File(image.path)),
                                  onRemove: () => _removeNewImage(index),
                                );
                              }).toList(),
                        ),
                        const SizedBox(height: 16),
                      ],

                      // Add images button
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed:
                              (_currentMediaUrls.length + _newImages.length) < 4
                                  ? _pickImages
                                  : null,
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            backgroundColor: ReportTheme.cardBackground,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                ReportTheme.cardRadius,
                              ),
                            ),
                            side: BorderSide(
                              color:
                                  (_currentMediaUrls.length +
                                              _newImages.length) <
                                          4
                                      ? ReportTheme.accentText
                                      : ReportTheme.secondaryText,
                            ),
                          ),
                          icon: Icon(
                            Icons.add_a_photo,
                            color:
                                (_currentMediaUrls.length + _newImages.length) <
                                        4
                                    ? ReportTheme.accentText
                                    : ReportTheme.secondaryText,
                          ),
                          label: Text(
                            'Add Images (${_currentMediaUrls.length + _newImages.length}/4)',
                            style: ReportTheme.votingButtonStyle.copyWith(
                              color:
                                  (_currentMediaUrls.length +
                                              _newImages.length) <
                                          4
                                      ? ReportTheme.accentText
                                      : ReportTheme.secondaryText,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Actions
            Container(
              padding: EdgeInsets.all(UIUtils.spacing20),
              decoration: BoxDecoration(
                color: ReportTheme.cardBackground,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(ReportTheme.containerRadius),
                  bottomRight: Radius.circular(ReportTheme.containerRadius),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed:
                          _isSubmitting
                              ? null
                              : () => Navigator.of(context).pop(),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        backgroundColor: ReportTheme.bottomSheetBackground,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            ReportTheme.buttonRadius,
                          ),
                          side: BorderSide(color: ReportTheme.cardBorder),
                        ),
                      ),
                      child: Text(
                        'Cancel',
                        style: ReportTheme.votingButtonStyle.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: ReportTheme.secondaryText,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isSubmitting ? null : _updateReport,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ReportTheme.agreeColor,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            ReportTheme.buttonRadius,
                          ),
                        ),
                        elevation: 0,
                      ),
                      child:
                          _isSubmitting
                              ? SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                              : const Text(
                                'Update',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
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

class _ImageTile extends StatelessWidget {
  final ImageProvider imageProvider;
  final VoidCallback onRemove;

  const _ImageTile({required this.imageProvider, required this.onRemove});

  void _showImageInFullScreen(
    BuildContext context,
    ImageProvider imageProvider,
  ) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierDismissible: true,
        pageBuilder: (context, animation, secondaryAnimation) {
          return _SingleImageViewer(imageProvider: imageProvider);
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: () {
            // Show full-screen image viewer for edit dialog images
            _showImageInFullScreen(context, imageProvider);
          },
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(ReportTheme.cardRadius),
              border: Border.all(color: ReportTheme.cardBorder),
              image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
            ),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: onRemove,
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: ReportTheme.disagreeColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: const Icon(Icons.close, color: Colors.white, size: 16),
            ),
          ),
        ),
      ],
    );
  }
}

class _AnimatedDropdownMenu extends StatelessWidget {
  final bool isMenuOpen;
  final Animation<double> menuSlideAnimation;
  final Animation<double> menuFadeAnimation;
  final VoidCallback onMenuToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _AnimatedDropdownMenu({
    required this.isMenuOpen,
    required this.menuSlideAnimation,
    required this.menuFadeAnimation,
    required this.onMenuToggle,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Main menu button
        _ActionButton(
          icon: isMenuOpen ? Icons.close_rounded : Icons.more_vert_rounded,
          color: ReportTheme.primaryText,
          backgroundColor: ReportTheme.bottomSheetContainer.withOpacity(0.9),
          onPressed: onMenuToggle,
        ),

        // Animated dropdown items
        AnimatedBuilder(
          animation: menuSlideAnimation,
          builder: (context, child) {
            return ClipRect(
              child: Transform.translate(
                offset: Offset(0, menuSlideAnimation.value * 60),
                child: Opacity(
                  opacity: menuFadeAnimation.value,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 8),
                      // Edit button
                      _ActionButton(
                        icon: Icons.edit_rounded,
                        color: Colors.blue,
                        onPressed: () {
                          onMenuToggle(); // Close menu first
                          onEdit();
                        },
                      ),
                      const SizedBox(height: 8),
                      // Delete button
                      _ActionButton(
                        icon: Icons.delete_rounded,
                        color: Colors.red,
                        onPressed: () {
                          onMenuToggle(); // Close menu first
                          onDelete();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

// Tappable media grid widget that replaces ReportMediaGrid
class _TappableReportMediaGrid extends StatelessWidget {
  final List<String> mediaUrls;
  final Function(String, int) onImageTap;

  const _TappableReportMediaGrid({
    required this.mediaUrls,
    required this.onImageTap,
  });

  @override
  Widget build(BuildContext context) {
    if (mediaUrls.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(width: double.infinity, child: _buildMediaGrid());
  }

  Widget _buildMediaGrid() {
    // Display up to 4 images, with exactly 3 images per row
    final int imagesToShow = mediaUrls.length > 4 ? 4 : mediaUrls.length;
    final List<Widget> rows = [];

    for (int i = 0; i < imagesToShow; i += 3) {
      final List<Widget> rowImages = [];

      // Add up to 3 images for this row
      for (int j = 0; j < 3 && i + j < imagesToShow; j++) {
        final int index = i + j;

        if (index == 3 && mediaUrls.length > 4) {
          rowImages.add(_buildImageWithOverlay(3, mediaUrls.length - 4));
        } else {
          rowImages.add(_buildSingleImage(index));
        }

        // Add spacing between images (except for the last image in the row)
        if (j < 2 && i + j + 1 < imagesToShow) {
          rowImages.add(const SizedBox(width: 8));
        }
      }

      rows.add(
        Row(mainAxisAlignment: MainAxisAlignment.start, children: rowImages),
      );

      // Add spacing between rows (except for the last row)
      if (i + 3 < imagesToShow) {
        rows.add(const SizedBox(height: 8));
      }
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: rows);
  }

  Widget _buildSingleImage(int index) {
    return GestureDetector(
      onTap: () => onImageTap(mediaUrls[index], index),
      child: Container(
        width: 92,
        height: 92,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ReportTheme.cardRadius),
          border: Border.all(color: ReportTheme.cardBorder),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(ReportTheme.cardRadius),
          child: Image.network(
            mediaUrls[index],
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                color: ReportTheme.cardBackground,
                child: Center(
                  child: CircularProgressIndicator(
                    value:
                        loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      ReportTheme.accentText,
                    ),
                  ),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: ReportTheme.cardBackground,
                child: Center(
                  child: Icon(
                    Icons.broken_image,
                    color: ReportTheme.secondaryText,
                    size: 32,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildImageWithOverlay(int index, int remainingCount) {
    return GestureDetector(
      onTap: () => onImageTap(mediaUrls[index], index),
      child: Container(
        width: 120 * UIUtils.widthMultiplier,
        height: 120 * UIUtils.heightMultiplier,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ReportTheme.cardRadius),
          border: Border.all(color: ReportTheme.cardBorder),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(ReportTheme.cardRadius),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                mediaUrls[index],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: ReportTheme.cardBackground,
                    child: Center(
                      child: Icon(
                        Icons.broken_image,
                        color: ReportTheme.secondaryText,
                        size: 32,
                      ),
                    ),
                  );
                },
              ),
              Container(
                color: Colors.black.withOpacity(0.6),
                child: Center(
                  child: Text(
                    '+$remainingCount',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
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
}

// Single image viewer for edit dialog images
class _SingleImageViewer extends StatefulWidget {
  final ImageProvider imageProvider;

  const _SingleImageViewer({required this.imageProvider});

  @override
  State<_SingleImageViewer> createState() => _SingleImageViewerState();
}

class _SingleImageViewerState extends State<_SingleImageViewer>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOut));

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void _closeViewer() {
    _fadeController.reverse().then((_) {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Opacity(opacity: _fadeAnimation.value, child: child);
      },
      child: Scaffold(
        backgroundColor: Colors.black.withOpacity(0.9),
        body: GestureDetector(
          onTap: _closeViewer,
          child: Stack(
            children: [
              // Blurred background
              Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.black.withOpacity(0.9),
              ),

              // Image viewer
              Center(
                child: InteractiveViewer(
                  panEnabled: true,
                  minScale: 0.5,
                  maxScale: 4.0,
                  child: GestureDetector(
                    onTap: () {}, // Prevent closing when tapping on image
                    child: Image(
                      image: widget.imageProvider,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          padding: EdgeInsets.all(UIUtils.spacing20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.error_outline,
                                color: Colors.white70,
                                size: 48,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Failed to load image',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),

              // Close button
              Positioned(
                top: MediaQuery.of(context).padding.top + 16,
                right: 16,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _closeViewer,
                    icon: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 24,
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
}
