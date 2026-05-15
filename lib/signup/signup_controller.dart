import 'package:flutter/material.dart';
import '../services/api_service.dart';

class SignupController {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final _apiService = ApiService();
  
  bool agreeToTerms = false;
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your full name';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    final emailRegex = RegExp(r'^[\w.-]+@[\w-]+\.[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }
    if (value.length < 8) {
      return 'Minimum 8 characters required';
    }
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'At least 1 uppercase letter required';
    }
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'At least 1 lowercase letter required';
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'At least 1 number required';
    }
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'At least 1 special character required';
    }
    if (value.contains(' ')) {
      return 'Password should not contain spaces';
    }
    
    String name = nameController.text.toLowerCase();
    String username = emailController.text.split('@')[0].toLowerCase();
    String password = value.toLowerCase();
    
    if (name.isNotEmpty && password.contains(name)) {
      return 'Password should not contain your name';
    }
    if (username.isNotEmpty && password.contains(username)) {
      return 'Password should not contain your username';
    }
    
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  Future<void> handleSignup(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      if (!agreeToTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please agree to the Terms of Service')),
        );
        return;
      }

      try {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const Center(child: CircularProgressIndicator()),
        );

        await _apiService.signup(nameController.text, emailController.text, passwordController.text);

        if (context.mounted) Navigator.pop(context);

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Account created successfully!')),
          );
          Navigator.pop(context);
        }
      } catch (e) {
        if (context.mounted) Navigator.pop(context);

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.toString())),
          );
        }
      }
    }
  }
}
