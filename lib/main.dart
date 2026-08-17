import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:airwatch_mukono/core/theme/app_theme.dart';
import 'package:airwatch_mukono/features/splash/presentation/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await Hive.initFlutter();
  // await Hive.openBox(AppConstants.readingsBox); // Can be initialized later in the provider

  // Firebase initialization can be added here once set up
  // await Firebase.initializeApp();

  runApp(
    const ProviderScope(
      child: AirWatchApp(),
    ),
  );
}

class AirWatchApp extends StatelessWidget {
  const AirWatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AirWatch Mukono',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
