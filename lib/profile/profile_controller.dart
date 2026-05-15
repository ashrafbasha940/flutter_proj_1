import 'package:flutter/material.dart';

class ProfileController {
  void navigateBack(BuildContext context) {
    Navigator.pop(context);
  }

  void handleSave() {
  }

  void handleSignOutAllDevices() {
  }

  void navigateToHome(BuildContext context) {
    Navigator.pushReplacementNamed(context, '/home');
  }

  void navigateToSettings(BuildContext context) {
    Navigator.pushReplacementNamed(context, '/settings');
  }
}
