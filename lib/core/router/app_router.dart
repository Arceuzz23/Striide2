import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/features/login/screens/welcome_screen.dart';
import 'package:striide_flutter/features/login/screens/auth_screen.dart';
import 'package:striide_flutter/features/login/screens/otp_verification_screen.dart';
import 'package:striide_flutter/features/splash_screen.dart';
import 'package:striide_flutter/features/home/screens/home.dart';
import 'package:striide_flutter/features/home/screens/map.dart';
import 'package:striide_flutter/features/profile/screens/profile_screen.dart';
import 'package:striide_flutter/features/friends/screens/friends_screen.dart';
import 'package:striide_flutter/features/onboarding/screens/complete_profile_1.dart';
import 'package:striide_flutter/features/onboarding/screens/complete_profile_2.dart';
import 'package:striide_flutter/features/onboarding/screens/invite_onboarding_screen.dart';
import 'package:striide_flutter/features/onboarding/screens/share_screen.dart';
import 'package:striide_flutter/features/feedback/screens/feedback_screen.dart';
import 'package:striide_flutter/features/report/screens/report.dart';
import 'package:striide_flutter/features/invite/screens/invite_screen.dart';
import 'package:striide_flutter/core/utils/animations.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mp;

/// Notifies [GoRouter] when Supabase session changes (e.g. magic link completion).
class _AuthRefreshNotifier extends ChangeNotifier {
  _AuthRefreshNotifier() {
    _subscription = Supabase.instance.client.auth.onAuthStateChange.listen((
      _,
    ) {
      notifyListeners();
    });
  }

  late final StreamSubscription<AuthState> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

class AppRouter {
  static final _authRefresh = _AuthRefreshNotifier();
  static final _supabase = Supabase.instance.client;

  static final GoRouter _router = GoRouter(
    refreshListenable: _authRefresh,
    initialLocation: '/',
    debugLogDiagnostics: true,
    routes: [
      // Splash Screen
      GoRoute(
        path: '/',
        name: 'splash',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const SplashScreen(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return FadeTransition(
                  opacity: CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeInOut,
                  ),
                  child: child,
                );
              },
            ),
      ),

      // Authentication Routes
      GoRoute(
        path: '/auth',
        name: 'auth',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const AuthScreen(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.0, 0.3),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutBack,
                      ),
                    ),
                    child: child,
                  ),
                );
              },
            ),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const LoginScreen(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
            ),
      ),
      GoRoute(
        path: '/otp-verification',
        name: 'otp-verification',
        pageBuilder: (context, state) {
          final email = state.extra as String?;
          return CustomTransitionPage(
            key: state.pageKey,
            child: OTPVerificationScreen(email: email ?? ''),
            transitionsBuilder: (
              context,
              animation,
              secondaryAnimation,
              child,
            ) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(1.0, 0.0),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ),
                ),
                child: FadeTransition(opacity: animation, child: child),
              );
            },
          );
        },
      ),

      // Onboarding Routes
      GoRoute(
        path: '/onboarding/profile-1',
        name: 'profile-1',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const CompleteProfile1(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.0, 0.3),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutBack,
                      ),
                    ),
                    child: child,
                  ),
                );
              },
            ),
      ),
      GoRoute(
        path: '/onboarding/profile-2',
        name: 'profile-2',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const CompleteProfile2(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
            ),
      ),

      GoRoute(
        path: '/onboarding/invite',
        name: 'onboarding-invite',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const InviteOnboardingScreen(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
            ),
      ),

      GoRoute(
        path: '/onboarding/share',
        name: 'share',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const ShareScreen(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.0, 0.3),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutBack,
                      ),
                    ),
                    child: child,
                  ),
                );
              },
            ),
      ),

      // Main App Routes
      GoRoute(
        path: '/home',
        name: 'home',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const HomeScreen(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.0, 0.3),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutBack,
                      ),
                    ),
                    child: child,
                  ),
                );
              },
            ),
      ),
      GoRoute(
        path: '/home/map',
        name: 'map',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const MapScreen(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0.0, 1.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
                  child: child,
                );
              },
            ),
      ),

      // Profile Routes
      GoRoute(
        path: '/profile',
        name: 'profile',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const ProfileScreen(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(-1.0, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
            ),
      ),

      // Friends Route
      GoRoute(
        path: '/friends',
        name: 'friends',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const FriendsScreen(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
            ),
      ),

      // Invite Route
      GoRoute(
        path: '/invite',
        name: 'invite',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const InviteScreen(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0.0, 1.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
            ),
      ),

      // Feature Routes
      GoRoute(
        path: '/feedback',
        name: 'feedback',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const FeedbackScreen(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.0, 0.3),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutBack,
                      ),
                    ),
                    child: child,
                  ),
                );
              },
            ),
      ),

      // Settings Route (placeholder for future implementation)
      GoRoute(
        path: '/settings',
        name: 'settings',
        pageBuilder:
            (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: _buildPlaceholderScreen(
                context,
                'Settings',
                'Settings screen coming soon!',
                Icons.settings,
              ),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
            ),
      ),
      // Add this route in the routes list
      GoRoute(
        path: '/report',
        name: 'report',
        pageBuilder: (context, state) {
          final position = state.extra as mp.Position?;
          return CustomTransitionPage(
            key: state.pageKey,
            child: ReportScreen(initialPosition: position ?? mp.Position(0, 0)),
            transitionsBuilder: (
              context,
              animation,
              secondaryAnimation,
              child,
            ) {
              return ScaleTransition(
                scale: Tween<double>(begin: 0.8, end: 1.0).animate(
                  CurvedAnimation(parent: animation, curve: Curves.elasticOut),
                ),
                child: FadeTransition(opacity: animation, child: child),
              );
            },
          );
        },
      ),
      // Add this method in the AppRouter class
    ],

    // Enhanced Error Handling
    errorPageBuilder:
        (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: Scaffold(
            body: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF6B18D8), Color(0xFF8442E0)],
                ),
              ),
              child: Center(
                child: FadeInWidget(
                  duration: AppAnimations.slowDuration,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Page not found',
                        style: Theme.of(
                          context,
                        ).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'The route "${state.matchedLocation}" does not exist',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),
                      AnimatedButton(
                        child: ElevatedButton.icon(
                          onPressed: () => context.go('/'),
                          icon: const Icon(Icons.home),
                          label: const Text('Go Home'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),

    // Route Redirect Logic
    redirect: (context, state) {
      final session = _supabase.auth.currentSession;
      final isLoggedIn = session != null;
      final currentLocation = state.matchedLocation;

      // Public routes that don't require authentication
      const publicRoutes = ['/', '/auth', '/login', '/otp-verification'];

      // Unauthenticated users cannot access protected routes
      if (!isLoggedIn && !publicRoutes.contains(currentLocation)) {
        return '/auth';
      }

      // Authenticated routing (home vs onboarding) is decided by the
      // splash screen on app start and by OTPVerificationScreen after login.
      // No redirect here so neither races with those profile checks.
      return null;
    },
  );

  static GoRouter get router => _router;

  // Enhanced Navigation Helper Methods

  // Authentication Navigation
  static void goToAuth(BuildContext context) {
    context.go('/auth');
  }

  static void goToLogin(BuildContext context) {
    context.go('/login');
  }

  static void goToOTPVerification(BuildContext context, String email) {
    context.go('/otp-verification', extra: email);
  }

  // Onboarding Navigation
  static void goToOnboardingProfile1(BuildContext context) {
    context.go('/onboarding/profile-1');
  }

  static void goToOnboardingProfile2(BuildContext context) {
    context.go('/onboarding/profile-2');
  }

  static void goToOnboardingInvite(BuildContext context) {
    context.go('/onboarding/invite');
  }

  static void goToOnboardingShare(BuildContext context) {
    context.go('/onboarding/share');
  }

  // Main App Navigation
  static void goToHome(BuildContext context) {
    context.go('/home');
  }

  static void goToMap(BuildContext context) {
    context.go('/home/map');
  }

  static void goToProfile(BuildContext context) {
    context.go('/profile');
  }

  static void goToFriends(BuildContext context) {
    context.go('/friends');
  }

  static void goToInvite(BuildContext context) {
    context.go('/invite');
  }

  // Feature Navigation
  static void goToFeedback(BuildContext context) {
    context.go('/feedback');
  }

  static void goToReport(BuildContext context, {mp.Position? initialPosition}) {
    context.go('/report', extra: initialPosition);
  }

  static void goToSettings(BuildContext context) {
    context.go('/settings');
  }

  // Advanced Navigation Methods
  static void pushNamed(
    BuildContext context,
    String name, {
    Map<String, String>? pathParameters,
    Map<String, dynamic>? queryParameters,
    Object? extra,
  }) {
    context.pushNamed(
      name,
      pathParameters: pathParameters ?? {},
      queryParameters: queryParameters ?? {},
      extra: extra,
    );
  }

  static void replaceNamed(
    BuildContext context,
    String name, {
    Map<String, String>? pathParameters,
    Map<String, dynamic>? queryParameters,
  }) {
    context.pushReplacementNamed(
      name,
      pathParameters: pathParameters ?? {},
      queryParameters: queryParameters ?? {},
    );
  }

  static void goBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/');
    }
  }

  // Utility Methods
  static void clearStackAndGoTo(BuildContext context, String path) {
    while (context.canPop()) {
      context.pop();
    }
    context.go(path);
  }

  static Future<T?> pushAsModal<T>(
    BuildContext context,
    Widget screen, {
    bool isDismissible = true,
  }) async {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      isDismissible: isDismissible,
      enableDrag: isDismissible,
      builder: (context) => screen,
    );
  }

  static Future<T?> pushAsDialog<T>(
    BuildContext context,
    Widget dialog, {
    bool barrierDismissible = true,
  }) async {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => dialog,
    );
  }

  // Route Information Getters
  static String getCurrentRoute(BuildContext context) {
    final GoRouterState state = GoRouterState.of(context);
    return state.matchedLocation;
  }

  static String? getCurrentRouteName(BuildContext context) {
    final GoRouterState state = GoRouterState.of(context);
    return state.name;
  }

  static Map<String, String> getCurrentPathParameters(BuildContext context) {
    final GoRouterState state = GoRouterState.of(context);
    return state.pathParameters;
  }

  static Map<String, String> getCurrentQueryParameters(BuildContext context) {
    final GoRouterState state = GoRouterState.of(context);
    return state.uri.queryParameters;
  }

  // Helper method for placeholder screens
  static Widget _buildPlaceholderScreen(
    BuildContext context,
    String title,
    String message,
    IconData icon,
  ) {
    return Scaffold(
      backgroundColor: const Color(0xFF282632),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
          ),
          onPressed: () => goBack(context),
        ),
        title: Text(title, style: const TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: Colors.white54),
            const SizedBox(height: 24),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              message,
              style: const TextStyle(color: Colors.white70, fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => goToHome(context),
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
