import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:striide_flutter/providers/friends_provider.dart';
import 'package:striide_flutter/features/invite/services/invite_handler.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Load environment variables
    await dotenv.load(fileName: AppAssets.envFile);

    // Initialize Supabase
    await Supabase.initialize(
      url:
          dotenv.env['SUPABASE_URL'] ??
          'https://zurouieuswfedzahyfot.supabase.co',
      anonKey: dotenv.env['SUPABASE_ANON_KEY'] ?? 'your-anon-key',
      realtimeClientOptions: const RealtimeClientOptions(
        timeout: Duration(seconds: 10),
      ),
    );

    // Setup Map
    await setupMap();

    // Initialize invite handling
    InviteHandler.initializeInviteHandling();

    runApp(const ProviderScope(child: MyApp()));
  } catch (error, stackTrace) {
    AppLogger.critical('App startup failed: $error', error, stackTrace);
    rethrow;
  }
}

Future<void> setupMap() async {
  try {
    final token = dotenv.env['MAPBOX_ACCESS_TOKEN'] ?? '';

    if (token.isEmpty) {
      AppLogger.error('MAPBOX_ACCESS_TOKEN is missing');
      return;
    }

    MapboxOptions.setAccessToken(token);
  } catch (error, stackTrace) {
    AppLogger.error('Mapbox initialization failed: $error', error, stackTrace);
    rethrow;
  }
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, _) {
        UIUtils.init(context);

        return MaterialApp.router(
          title: 'Striide',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          themeMode: ThemeMode.light,
          routerConfig: AppRouter.router,
          builder: (context, child) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              InviteHandler.setContext(context);

              // Initialize friends provider to load friend requests
              try {
                final friendsNotifier = ref.read(
                  friendsNotifierProvider.notifier,
                );

                // Trigger initial load of friends data
                Future.microtask(() async {
                  try {
                    await friendsNotifier.refreshFriends();
                  } catch (e) {
                    AppLogger.error(
                      'Failed to load friends data on startup: $e',
                    );
                  }
                });
              } catch (e) {
                AppLogger.error('Failed to initialize friends provider: $e');
              }
            });
            return child ?? const SizedBox.shrink();
          },
        );
      },
    );
  }
}
