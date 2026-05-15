import 'package:flutter/material.dart';

class SettingsController {
  bool pushNotifications = true;
  bool emailAlerts = false;
  bool touchId = true;

  void handleLogout(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Your account has been successfully logged out'),
        backgroundColor: const Color(0xFF0052CC),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(20),
      ),
    );
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  void navigateBack(BuildContext context) {
    Navigator.pop(context);
  }

  void navigateToHome(BuildContext context) {
    Navigator.pushReplacementNamed(context, '/home');
  }
}
