import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    AppLogger.info('SplashScreen displayed');
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(Duration(milliseconds: AppConstants.splashDuration));
    if (!mounted) return;

    final session = Supabase.instance.client.auth.currentSession;

    // No active session — go to auth
    if (session == null) {
      AppLogger.navigation('SplashScreen', 'AuthScreen');
      context.go('/auth');
      return;
    }

    // Validate the session is still recognised by the server.
    // Only sign out on explicit auth rejection (401/403). Network errors
    // are transient and must NOT cause a logout.
    try {
      await Supabase.instance.client.auth.getUser();
    } catch (e) {
      if (_isAuthRejection(e)) {
        AppLogger.error('Session rejected by server – signing out: $e');
        await Supabase.instance.client.auth.signOut();
        if (mounted) context.go('/auth');
        return;
      }
      // Network / timeout error – proceed with the cached session.
      AppLogger.warning('getUser failed (network?) – continuing with cached session: $e');
    }

    // Active, confirmed session — check whether the user has completed onboarding
    try {
      final userId = session.user.id;
      final profileData =
          await Supabase.instance.client
              .from('profiles')
              .select('first_name')
              .eq('user_id', userId)
              .maybeSingle();

      if (!mounted) return;

      final hasCompletedProfile =
          profileData != null &&
          profileData['first_name'] != null &&
          profileData['first_name'].toString().isNotEmpty;

      if (hasCompletedProfile) {
        AppLogger.navigation('SplashScreen', 'HomeScreen');
        context.go('/home');
      } else {
        AppLogger.navigation('SplashScreen', 'OnboardingProfile1');
        context.go('/onboarding/profile-1');
      }
    } catch (e) {
      AppLogger.error('Splash profile check failed: $e');
      if (mounted) context.go('/auth');
    }
  }

  /// Returns true only when the server explicitly rejects the token
  /// (HTTP 401 / 403 / "user_not_found"). Network failures must NOT sign out.
  bool _isAuthRejection(Object e) {
    if (e is AuthApiException) {
      final code = e.statusCode;
      return code == '401' || code == '403' ||
          (e.code != null && e.code!.contains('user_not_found'));
    }
    // AuthRetryableFetchException = network error → not a rejection
    if (e is AuthRetryableFetchException) return false;
    if (e is SocketException) return false;
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return GradientContainer(
      child: Align(
        alignment: Alignment.center,
        child: FadeInWidget(
          duration: const Duration(milliseconds: 800),
          delay: const Duration(milliseconds: 200),
          slideOffset: const Offset(0.0, 0.5),
          curve: Curves.easeOutBack,
          child: const Text(
            'Striide',
            style: TextStyle(
              decoration: TextDecoration.none,
              color: Colors.white,
              fontSize: 64,
              fontWeight: FontWeight.bold,
              fontFamily: 'Inter',
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      ),
    );
  }
}
