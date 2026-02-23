import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/ai_monitoring_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/live_location_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/smartwatch_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/trusted_contacts_screen.dart';
import 'services/app_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = AppController()..initialize();
  runApp(SheShieldApp(controller: controller));
}

class SheShieldApp extends StatelessWidget {
  const SheShieldApp({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return MaterialApp(
          title: 'SheShield AI',
          debugShowCheckedModeBanner: false,
          themeMode: controller.darkMode ? ThemeMode.dark : ThemeMode.light,
          theme: _buildTheme(Brightness.light),
          darkTheme: _buildTheme(Brightness.dark),
          routes: {
            '/': (context) => SplashScreen(controller: controller),
            '/onboarding': (context) => OnboardingScreen(controller: controller),
            '/auth': (context) => AuthScreen(controller: controller),
            '/home': (context) => HomeShell(controller: controller),
          },
          initialRoute: '/',
        );
      },
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    const seed = Color(0xFFB11226);
    final isDark = brightness == Brightness.dark;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: seed,
        brightness: brightness,
      ).copyWith(
        primary: const Color(0xFFB11226),
        secondary: const Color(0xFFFF4E8A),
        tertiary: const Color(0xFF1F2937),
        surface: isDark ? const Color(0xFF111827) : Colors.white,
      ),
      scaffoldBackgroundColor: isDark ? const Color(0xFF0B1220) : const Color(0xFFF9FAFB),
      textTheme: GoogleFonts.poppinsTextTheme(),
      cardTheme: CardThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: isDark ? Colors.white10 : Colors.white,
      ),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.controller});

  final AppController controller;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardScreen(controller: widget.controller),
      TrustedContactsScreen(controller: widget.controller),
      SmartwatchScreen(controller: widget.controller),
      AiMonitoringScreen(controller: widget.controller),
      LiveLocationScreen(controller: widget.controller),
      SettingsScreen(controller: widget.controller),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        child: KeyedSubtree(
          key: ValueKey(index),
          child: pages[index],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.contacts_rounded), label: 'Contacts'),
          NavigationDestination(icon: Icon(Icons.watch_rounded), label: 'Watch'),
          NavigationDestination(icon: Icon(Icons.graphic_eq_rounded), label: 'AI'),
          NavigationDestination(icon: Icon(Icons.map_rounded), label: 'Location'),
          NavigationDestination(icon: Icon(Icons.settings_rounded), label: 'Settings'),
        ],
      ),
    );
  }
}
