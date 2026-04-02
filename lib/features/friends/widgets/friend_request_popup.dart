import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';
import 'package:striide_flutter/features/friends/services/friends_service.dart';
import 'package:striide_flutter/core/services/friend_request_notification_service.dart';

class FriendRequestPopup extends StatefulWidget {
  final List<Map<String, dynamic>> friendRequests;
  final VoidCallback? onDismiss;

  const FriendRequestPopup({
    super.key,
    required this.friendRequests,
    this.onDismiss,
  });

  @override
  State<FriendRequestPopup> createState() => _FriendRequestPopupState();
}

class _FriendRequestPopupState extends State<FriendRequestPopup>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _fadeController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeOutBack),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOut));

    // Start animation
    _fadeController.forward();
    _scaleController.forward();
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _dismissPopup() async {
    await _scaleController.reverse();
    await _fadeController.reverse();
    if (mounted) {
      widget.onDismiss?.call();
    }
  }

  Future<void> _acceptRequest(String inviterId) async {
    final success = await FriendsService.acceptFriendRequest(inviterId);
    if (success) {
      await _dismissPopup();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Friend request accepted! 🎉'),
            backgroundColor: Color(0xFF4CAF50),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<void> _rejectRequest(String inviterId) async {
    final bool? shouldReject = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF3F3F4A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Decline Friend Request',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w600,
            ),
          ),
          content: const Text(
            'Are you sure you want to decline this friend request?',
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
                'Yes, Decline',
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

    if (shouldReject != true) return;

    final success = await FriendsService.rejectFriendRequest(inviterId);
    if (success) {
      await _dismissPopup();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.friendRequests.isEmpty) {
      return const SizedBox.shrink();
    }

    // Show only the first friend request in the popup
    final request = widget.friendRequests.first;
    final profile = request['profiles'] as Map<String, dynamic>?;

    if (profile == null) {
      return const SizedBox.shrink();
    }

    final firstName = profile['first_name'] ?? '';
    final lastName = profile['last_name'] ?? '';
    final username = profile['username'] ?? '';
    final inviterId = profile['user_id'] ?? '';

    String displayName = firstName;
    if (lastName.isNotEmpty && firstName != '[My Friend]') {
      displayName = '$firstName $lastName';
    }

    return Material(
      color: Colors.black54,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Center(
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: UIUtils.spacing24),
                decoration: BoxDecoration(
                  color: const Color(0xFF3F3F4A),
                  borderRadius: BorderRadius.circular(UIUtils.spacing16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.all(UIUtils.spacing24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Profile circle with initials
                      Container(
                        width: 80,
                        height: 80,
                        decoration: const BoxDecoration(
                          color: Color(0xFF8B5CF6),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            firstName.isNotEmpty
                                ? firstName[0].toUpperCase()
                                : 'U',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Nunito',
                            ),
                          ),
                        ),
                      ),

                      UIUtils.verticalSpace16,

                      // Friend Request text
                      const Text(
                        'Friend Request',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Nunito',
                        ),
                      ),

                      UIUtils.verticalSpace8,

                      // User name
                      Text(
                        displayName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Nunito',
                        ),
                        textAlign: TextAlign.center,
                      ),

                      if (username.isNotEmpty) ...[
                        UIUtils.verticalSpace4,
                        Text(
                          '@$username',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 14,
                            fontFamily: 'Nunito',
                          ),
                        ),
                      ],

                      if (widget.friendRequests.length > 1) ...[
                        UIUtils.verticalSpace8,
                        Text(
                          'and ${widget.friendRequests.length - 1} other${widget.friendRequests.length > 2 ? 's' : ''}',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 12,
                            fontFamily: 'Nunito',
                          ),
                        ),
                      ],

                      UIUtils.verticalSpace24,

                      // Action buttons
                      Row(
                        children: [
                          // Reject button
                          Expanded(
                            child: TextButton(
                              onPressed: () => _rejectRequest(inviterId),
                              style: TextButton.styleFrom(
                                backgroundColor: const Color(0xFF6B7280),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(
                                  vertical: UIUtils.spacing12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    UIUtils.spacing8,
                                  ),
                                ),
                              ),
                              child: const Text(
                                'Delete',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Nunito',
                                ),
                              ),
                            ),
                          ),

                          UIUtils.horizontalSpace12,

                          // Accept button
                          Expanded(
                            child: TextButton(
                              onPressed: () => _acceptRequest(inviterId),
                              style: TextButton.styleFrom(
                                backgroundColor: const Color(0xFF3B82F6),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(
                                  vertical: UIUtils.spacing12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    UIUtils.spacing8,
                                  ),
                                ),
                              ),
                              child: const Text(
                                'Confirm',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Nunito',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      UIUtils.verticalSpace16,

                      // View All button
                      TextButton(
                        onPressed: _dismissPopup,
                        child: Text(
                          widget.friendRequests.length > 1
                              ? 'View All Requests'
                              : 'View Later',
                          style: TextStyle(
                            color: const Color(0xFF8B5CF6),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Nunito',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Show the friend request popup
  static Future<void> show(
    BuildContext context,
    List<Map<String, dynamic>> requests,
  ) async {
    if (requests.isEmpty) return;

    await showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black54,
      builder: (BuildContext context) {
        return FriendRequestPopup(
          friendRequests: requests,
          onDismiss: () => Navigator.of(context).pop(),
        );
      },
    );

    // Mark requests as viewed after showing popup
    await FriendRequestNotificationService.markFriendRequestsAsViewed();
  }
}
