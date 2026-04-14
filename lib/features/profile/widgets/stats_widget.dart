import 'dart:async';
import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/animations.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';
import 'package:striide_flutter/features/friends/screens/friends_screen.dart';
import 'package:striide_flutter/features/friends/services/friends_service.dart';
import 'package:striide_flutter/core/services/friend_request_notification_service.dart';

class StatsWidget extends StatefulWidget {
  final int
  friendsCount; // Keep for backwards compatibility but won't use for current user
  final int reportsCount;

  const StatsWidget({
    super.key,
    required this.friendsCount,
    required this.reportsCount,
  });

  @override
  State<StatsWidget> createState() => _StatsWidgetState();
}

class _StatsWidgetState extends State<StatsWidget> with WidgetsBindingObserver {
  int _liveFriendsCount = 0;
  bool _isLoadingFriendsCount = true;
  bool _hasNewFriendRequests = false;
  int _newRequestsCount = 0;
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadLiveFriendsCount();
    _checkForNewFriendRequests();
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

    // Refresh friend count and notifications when app comes back to foreground
    if (state == AppLifecycleState.resumed) {
      _loadLiveFriendsCount();
      _checkForNewFriendRequests();
    }
  }

  void _setupPeriodicRefresh() {
    // Refresh friend count and notifications every 15 seconds
    _refreshTimer = Timer.periodic(const Duration(seconds: 15), (timer) {
      if (mounted) {
        _loadLiveFriendsCount();
        _checkForNewFriendRequests();
      }
    });
  }

  Future<void> _checkForNewFriendRequests() async {
    try {
      final hasNew =
          await FriendRequestNotificationService.hasNewFriendRequests();
      final newCount =
          await FriendRequestNotificationService.getNewFriendRequestsCount();

      if (mounted) {
        setState(() {
          _hasNewFriendRequests = hasNew;
          _newRequestsCount = newCount;
        });
      }
    } catch (e) {
      // Silent fail for notifications
    }
  }

  Future<void> _loadLiveFriendsCount() async {
    try {
      final count = await FriendsService.getFriendsCount();
      if (mounted) {
        setState(() {
          _liveFriendsCount = count;
          _isLoadingFriendsCount = false;
        });
      }
    } catch (e) {
      // Fallback to cached count if live count fails
      if (mounted) {
        setState(() {
          _liveFriendsCount = widget.friendsCount;
          _isLoadingFriendsCount = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: UIUtils.spacing24),
      padding: EdgeInsets.all(UIUtils.spacing20),
      decoration: BoxDecoration(
        color: const Color(0xFF3F3F4A),
        borderRadius: BorderRadius.circular(UIUtils.spacing12),
      ),
      child: Column(
        children: [
          // Friends row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    AppAnimations.slideTransition(
                      const FriendsScreen(),
                      begin: const Offset(1.0, 0.0),
                    ),
                  ).then((_) {
                    if (mounted) {
                      _loadLiveFriendsCount();
                      _checkForNewFriendRequests();
                    }
                  });
                },
                child: Row(
                  children: [
                    Text(
                      'Friends',
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                        decorationThickness: 2,
                        color: Colors.white,
                        fontSize: UIUtils.responsiveFontSize(16),
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (_hasNewFriendRequests) ...[
                      const SizedBox(width: 8),
                      Text(
                        '(new friend request${_newRequestsCount > 1 ? 's' : ''})',
                        style: TextStyle(
                          color: const Color(0xFFE5B73B),
                          fontSize: UIUtils.responsiveFontSize(12),
                          fontFamily: 'Nunito',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              _isLoadingFriendsCount
                  ? SizedBox(
                    width: UIUtils.spacing16,
                    height: UIUtils.spacing16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2 * UIUtils.widthMultiplier,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFFE5B73B),
                      ),
                    ),
                  )
                  : Text(
                    '$_liveFriendsCount',
                    style: TextStyle(
                      color: const Color(0xFFE5B73B),
                      fontSize: UIUtils.responsiveFontSize(16),
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
            ],
          ),

          UIUtils.verticalSpace16,

          // Reports row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Number of reports',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: UIUtils.responsiveFontSize(16),
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '${widget.reportsCount}',
                style: TextStyle(
                  color: const Color(0xFFE5B73B),
                  fontSize: UIUtils.responsiveFontSize(16),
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
}
