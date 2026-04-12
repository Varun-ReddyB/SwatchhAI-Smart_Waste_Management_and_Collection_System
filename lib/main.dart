import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/main_navigation.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const SwatchhAIApp());
}

class SwatchhAIApp extends StatelessWidget {
  const SwatchhAIApp({super.key});

  static const Color primaryColor = Color(0xFF6A1B9A);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SwatchhAI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
        ),
      ),

      // ✅ ALWAYS START WITH SPLASH
      home: const SplashScreen(),

      routes: {
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const SignupScreen(),
        '/home': (_) => const MainNavigation(),
      },
    );
  }
}
