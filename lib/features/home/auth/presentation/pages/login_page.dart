import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:no_escape/Main%20Components/animated_tap.dart';
import 'package:no_escape/Main%20Components/main_scaffold.dart';
import 'package:no_escape/features/home/auth/presentation/cubits/auth_cubit.dart';
import 'package:no_escape/features/home/auth/presentation/components/my_textfield.dart';
import 'package:no_escape/features/home/auth/presentation/components/glass_button.dart';

class LoginPage extends StatefulWidget {
  final void Function()? togglePages;

  const LoginPage({super.key, required this.togglePages});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final authCubit = context.read<AuthCubit>(); 
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() {
    final String email = emailController.text.trim();
    final String password = passwordController.text.trim();

    if (email.isNotEmpty && password.isNotEmpty) {
      authCubit.login(email, password);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter both email & password!")),
      );
    }
  }

  void openForgotPasswordScreen() {
    Navigator.push(
      context, 
      MaterialPageRoute(builder: (context) => const MainScaffold()),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        // Automatically switches icon colors for visibility
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: colorScheme.surface,
        systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      ),
      child: Scaffold(
        // Use surface instead of primary to ensure readability in both modes
        backgroundColor: colorScheme.surface,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60),
                  
                  // Brand Logo (Stays Blue)
                  Center(
                    child: Image.asset(
                      'assets/images/auth/login.png', // Replace with your image path
                      width: 170, // Use width/height to control size
                      height: 170,
                      // color: Color(0xFF0070E0), // Use color for tinting the image (optional)
                    ),
                  ),

                  const SizedBox(height: 50),

                  // EMAIL TEXTFIELD
                  MyTextfield(
                    controller: emailController,
                    hintText: "Email",
                    obscureText: false,
                  ),

                  const SizedBox(height: 16),

                  // PASSWORD TEXTFIELD
                  MyTextfield(
                    controller: passwordController,
                    hintText: "Password",
                    obscureText: true,
                  ),

                  const SizedBox(height: 12),

                  // FORGOT PASSWORD LINK (Stays Blue)
                  AnimatedTapButton(
                    onTap: () {  },
                    child: TextButton(
                      onPressed: openForgotPasswordScreen,
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      child: const Text(
                        'Forgot password?',
                        style: TextStyle(
                          color: Color(0xFF0070E0),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // LOGIN BUTTON (Stays Blue)
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0070E0),
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Log In',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),


                  Row(
                    children: [
                      // Left Line
                      Expanded(
                        child: Divider(
                          color: colorScheme.tertiary,
                          endIndent: 10, // Spacing between line and text
                        ),
                      ),
                      // The Text
                      Text(
                        "OR",
                        style:
                            TextStyle(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                      ),
                      // Right Line
                      Expanded(
                        child: Divider(
                          color: colorScheme.tertiary,
                          indent: 10, // Spacing between text and line
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GlassIconButtonCard(
                        imagePath: 'assets/icons/apple.png',
                        iconColor: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : Colors.black,
                        onTap: () {},
                      ),
                      const SizedBox(width: 14),
                      GlassIconButtonCard(
                        imagePath: 'assets/icons/google.png', 
                        onTap: () {},
                      ), 
                    ],
                  ),

                  const SizedBox(height: 16),

                  // SIGN UP / TOGGLE PAGES BUTTON
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account? ",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                      GestureDetector(
                        onTap: widget.togglePages,
                        child: const Text(
                          "Register",
                          style: TextStyle(
                            color: Color(0xFF0070E0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )

                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}