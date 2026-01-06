import 'package:flutter/material.dart';
import 'package:no_escape/features/home/auth/presentation/pages/login_page.dart';
import 'package:no_escape/features/home/auth/presentation/pages/register_page.dart';

class AuthPage extends StatefulWidget {
  // Add this: allows you to start on Register instead of Login
  final bool startWithLogin;

  const AuthPage({
    super.key,
    this.startWithLogin = true, // Default is still Login
  });

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  // Use a late variable to initialize based on the widget parameter
  late bool showLoginPage;

  @override
  void initState() {
    super.initState();
    // Initialize state from the constructor parameter
    showLoginPage = widget.startWithLogin;
  }

  void togglePages() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: showLoginPage
          ? LoginPage(
              key: const ValueKey('LoginPage'), 
              togglePages: togglePages,
            )
          : RegisterPage(
              key: const ValueKey('RegisterPage'), 
              togglePages: togglePages,
            ),
    );
  }
}