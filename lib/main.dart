import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:google_fonts/google_fonts.dart';

import 'data/progress_database.dart';
import 'features/auth/auth_screen.dart';
import 'features/about/about_screen.dart';
import 'features/guide/waste_guide_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'features/trail/level_trail_screen.dart';
import 'features/navigation/app_routes.dart';
import 'features/menu/main_menu_screen.dart';
import 'features/settings/settings_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux)) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  // Initialize database BEFORE showing the app to ensure session restoration works reliably.
  try {
    await ProgressDatabase.instance.database.timeout(
      const Duration(seconds: 10),
    );
  } catch (e) {
    debugPrint('Database initialization failed: $e');
  }

  runApp(const SortItOutApp());
}

class SortItOutApp extends StatelessWidget {
  const SortItOutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SortIt Out',
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E7D32)),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.auth,
      routes: <String, WidgetBuilder>{
        AppRoutes.auth: (_) => const AuthScreen(),
        AppRoutes.home: (_) => const MainMenuScreen(),
        AppRoutes.play: (_) => const LevelTrailScreen(),
        AppRoutes.guide: (_) => const WasteGuideScreen(),
        AppRoutes.leaderboard: (_) => const LeaderboardRouteScreen(),
        AppRoutes.settings: (_) => const SettingsScreen(),
        AppRoutes.about: (_) => const AboutScreen(),
      },
    );
  }
}
  