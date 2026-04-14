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
  void initState() {
    super.initState();
    // Run once after the first frame so that the widget tree + router are ready.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      InviteHandler.setContext(context);
      // Reading the provider here triggers FriendsNotifier.build() which
      // loads the data automatically. We deliberately do NOT call
      // refreshFriends() manually — doing so from builder (which fires on
      // every rebuild) was causing concurrent calls on a disposed ref.
      ref.read(friendsProvider);
    });
  }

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
            return child ?? const SizedBox.shrink();
          },
        );
      },
    );
  }
}
