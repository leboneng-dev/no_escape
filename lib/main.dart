// MAIN ENTRY POINT OF THE APP
// - Initializes Firebase
// - Sets up Dependency Injection (Repository + Cubit + ThemeController)
// - Determines which screen to show based on auth state

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart'; // Required for ChangeNotifierProvider

// Auth Imports
import 'package:no_escape/features/home/auth/data/firebase_auth_repo.dart';
import 'package:no_escape/features/home/auth/presentation/components/loading.dart';
import 'package:no_escape/features/home/auth/presentation/cubits/auth_cubit.dart';
import 'package:no_escape/features/home/auth/presentation/cubits/auth_states.dart';
import 'package:no_escape/features/home/auth/presentation/pages/auth_page.dart';

// Theme Imports
import 'package:no_escape/features/themes/dark_theme.dart';
import 'package:no_escape/features/themes/light_theme.dart';
import 'package:no_escape/Main%20Components/theme_controller.dart';

// Project Imports
import 'package:no_escape/firebase_options.dart';
import 'package:no_escape/Main%20Components/main_scaffold.dart';

void main() async {
  // Ensure Flutter widgets are ready
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    // Wrap the entire app with the Theme Controller
    ChangeNotifierProvider(
      create: (_) => AppThemeController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch the theme controller for changes
    final themeController = context.watch<AppThemeController>();

    return RepositoryProvider(
      // Provide FirebaseAuthRepo to the app
      create: (_) => FirebaseAuthRepo(),
      child: BlocProvider<AuthCubit>(
        create: (context) => AuthCubit(
          authRepo: context.read<FirebaseAuthRepo>(),
        )..checkAuth(), // Immediately check authentication on startup
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          
          // --- Theme Configuration ---
          theme: lightMode,
          darkTheme: darkMode,
          themeMode: themeController.mode, // Dynamically switches based on controller
          // ---------------------------

          // Listen + React to authentication state changes
          home: BlocConsumer<AuthCubit, AuthState>(
            builder: (context, state) {
              // Not authenticated → show login / register page
              if (state is Unauthenticated) {
                return const AuthPage();
              }

              // Authenticated → show home screen
              if (state is Authenticated) {
                return const MainScaffold();
              }

              // Default → Loading indicator
              return const LoadingScreen();
            },

            // Listen for auth errors and show snackbar
            listener: (context, state) {
              if (state is AuthError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message)),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}