import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';

void main() {
  runApp(const DeliverEatApp());
}

class DeliverEatApp extends StatelessWidget {
  const DeliverEatApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔜 Semaine 2 : englober avec MultiProvider (AuthProvider, etc.)
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: const _PlaceholderHome(),
    );
  }
}

/// Écran temporaire — remplacé par SplashScreen en Semaine 2
class _PlaceholderHome extends StatelessWidget {
  const _PlaceholderHome();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('DeliverEat — Semaine 1 ✅:')),
    );
  }
}
