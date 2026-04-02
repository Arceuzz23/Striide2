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
    // A stale/orphaned JWT (e.g. after a project reset) will fail here.
    try {
      await Supabase.instance.client.auth.getUser();
    } catch (e) {
      AppLogger.error('Session validation failed – signing out: $e');
      await Supabase.instance.client.auth.signOut();
      if (mounted) context.go('/auth');
      return;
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
