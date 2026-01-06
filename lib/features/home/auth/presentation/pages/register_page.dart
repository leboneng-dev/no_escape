import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:no_escape/features/home/auth/presentation/cubits/auth_cubit.dart';
import 'package:no_escape/features/home/auth/presentation/components/my_textfield.dart';
import 'package:no_escape/features/home/auth/presentation/components/glass_button.dart';

class RegisterPage extends StatefulWidget {
  final void Function()? togglePages;

  const RegisterPage({
    super.key,
    required this.togglePages,
  });

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // TEXT CONTROLLERS
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // REGISTER logic
  void register() {
    final String name = nameController.text.trim();
    final String email = emailController.text.trim();
    final String password = passwordController.text.trim();
    final String confirmPassword = confirmPasswordController.text.trim();

    final authCubit = context.read<AuthCubit>();

    if (name.isNotEmpty &&
        email.isNotEmpty &&
        password.isNotEmpty &&
        confirmPassword.isNotEmpty) {
      if (password == confirmPassword) {
        authCubit.register(name, email, password);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Passwords do not match!")),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please complete all fields!")),
      );
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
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
        // Dynamic icon brightness based on theme
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: colorScheme.surface,
        systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      ),
      child: Scaffold(
        // Dynamic background from theme
        backgroundColor: colorScheme.surface,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  
                  // Brand Logo (Blue color matched to Login Page)
                  Center(
                    child: Image.asset(
                      'assets/images/auth/signup.png', // Replace with your image path
                      width: 150, // Use width/height to control size
                      height: 150,
                      // color: Color(0xFF0070E0), // Use color for tinting the image (optional)
                    ),
                  ),
                  
                  const SizedBox(height: 30),

                  // TITLE
                  Text(
                    "Create your account",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      // Pulls primary color (Black in light, White in dark)
                      color: colorScheme.primary,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // NAME FIELD
                  MyTextfield(
                    controller: nameController,
                    hintText: "Full Name",
                    obscureText: false,
                  ),

                  const SizedBox(height: 16),

                  // EMAIL FIELD
                  MyTextfield(
                    controller: emailController,
                    hintText: "Email",
                    obscureText: false,
                  ),

                  const SizedBox(height: 16),

                  // PASSWORD FIELD
                  MyTextfield(
                    controller: passwordController,
                    hintText: "Password",
                    obscureText: true,
                  ),

                  const SizedBox(height: 16),

                  // CONFIRM PASSWORD FIELD
                  MyTextfield(
                    controller: confirmPasswordController,
                    hintText: "Confirm Password",
                    obscureText: true,
                  ),

                  const SizedBox(height: 40),

                  // REGISTER BUTTON (Blue color matched to Login Page)
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: register,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0070E0),
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Register',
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

                  // BACK TO LOGIN BUTTON
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Already have an account? ",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                      GestureDetector(
                        onTap: widget.togglePages,
                        child: const Text(
                          "Login",
                          style: TextStyle(
                            color: Color(0xFF0070E0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )

                    ],
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}