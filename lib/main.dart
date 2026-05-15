import 'package:flutter/material.dart';
import 'login/login_screen.dart';
import 'signup/signup_screen.dart';
import 'home/home_screen.dart';
import 'profile/profile_screen.dart';
import 'settings/settings_screen.dart';

void main() {
  runApp(const CoreProApp());
}

class CoreProApp extends StatelessWidget {
  const CoreProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CorePro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0052CC)),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const HomeScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
