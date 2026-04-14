import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:striide_flutter/providers/user_profile_provider.dart';

class ProfileButton extends ConsumerStatefulWidget {
  const ProfileButton({super.key});

  @override
  ConsumerState<ProfileButton> createState() => _ProfileButtonState();
}

class _ProfileButtonState extends ConsumerState<ProfileButton>
    with WidgetsBindingObserver {
  bool _hasNewFriendRequests = false;
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkForNewRequests();
    _refreshTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      _checkForNewRequests();
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      _checkForNewRequests();
    }
  }

  Future<void> _checkForNewRequests() async {
    try {
      final hasNew =
          await FriendRequestNotificationService.hasNewFriendRequests();
      if (mounted) {
        setState(() {
          _hasNewFriendRequests = hasNew;
        });
      }
    } catch (e) {
      // Silent fail
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProfile = ref.watch(currentUserProfileProvider);
    final colorScheme = Theme.of(context).colorScheme;

    // Get user initials
    String initials = 'U'; // Default fallback
    if (userProfile != null) {
      final firstName = userProfile.firstName ?? '';
      final lastName = userProfile.lastName ?? '';
      if (firstName.isNotEmpty && lastName.isNotEmpty) {
        initials = '${firstName[0]}${lastName[0]}'.toUpperCase();
      } else if (firstName.isNotEmpty) {
        initials = firstName[0].toUpperCase();
      } else if (lastName.isNotEmpty) {
        initials = lastName[0].toUpperCase();
      }
    }

    // Use the notification service for determining if red dot should show
    final hasPendingRequests = _hasNewFriendRequests;

    return SizedBox(
      width: UIUtils.homeProfileButtonSize,
      height: UIUtils.homeProfileButtonSize,
      child: Stack(
        children: [
          // Main profile button
          FloatingActionButton(
            heroTag: "profile_button",
            shape: CircleBorder(
              side: BorderSide(
                color: colorScheme.surface,
                width: UIUtils.homeProfileButtonBorderWidth,
              ),
            ),
            backgroundColor: colorScheme.primary,
            onPressed: () => context.push('/profile'),
            child: Text(
              initials,
              style: TextStyle(
                color: colorScheme.onPrimary,
                fontSize: UIUtils.responsiveFontSize(18),
                fontWeight: FontWeight.w700,
                fontFamily: 'Montserrat',
              ),
            ),
          ),

          // Alert dot for pending friend requests
          if (hasPendingRequests)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: UIUtils.spacing16,
                height: UIUtils.spacing16,
                decoration: BoxDecoration(
                  color: const Color(0xFFff7a4b),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white, 
                    width: 2 * UIUtils.widthMultiplier,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: UIUtils.spacing4,
                      offset: Offset(0, 2 * UIUtils.heightMultiplier),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
