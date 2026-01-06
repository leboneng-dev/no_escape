import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,

  // ---- GLOBAL FONT ----
  fontFamily: 'Ubuntu',

  // ---- SCAFFOLD ----
  scaffoldBackgroundColor: const Color(0xFFF5F7FA),

  // ---- COLOR SCHEME ----
  colorScheme: const ColorScheme.light(
    primary: Colors.black87,
    secondary: Colors.black54,
    tertiary: Colors.white,
    surface: Color(0xFFF5F7FA),
    onSurface: Colors.black87,
    onSurfaceVariant: Colors.black54,
    surfaceContainer: Colors.white,
  ),

  // ---- APP BAR ----
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
    iconTheme: IconThemeData(color: Colors.black),
    centerTitle: false,
    titleTextStyle: TextStyle(
      fontFamily: 'Ubuntu',
      color: Colors.black,
      fontSize: 18,
      fontWeight: FontWeight.w500,
    ),
  ),

  // ---- ICONS ----
  iconTheme: const IconThemeData(
    color: Colors.black87,
    size: 26,
  ),

  // ---- TEXT ----
  textTheme: const TextTheme(
    bodyLarge: TextStyle(
      fontFamily: 'Ubuntu',
      color: Colors.black87,
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),
    bodyMedium: TextStyle(
      fontFamily: 'Ubuntu',
      color: Colors.black87,
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      fontFamily: 'Ubuntu',
      color: Colors.black54,
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
  ),

  // ---- LIST TILES ----
  listTileTheme: const ListTileThemeData(
    tileColor: Colors.white,
    iconColor: Colors.black87,
    titleTextStyle: TextStyle(
      fontFamily: 'Ubuntu',
      color: Colors.black87,
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),
    contentPadding: EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 4,
    ),
  ),

  // ---- DIVIDERS ----
  dividerTheme: const DividerThemeData(
    color: Color(0xFFE1E2E5),
    thickness: 1,
  ),

  // ---- BOTTOM NAV (WhatsApp / Google-tier) ----
  navigationBarTheme: NavigationBarThemeData(
    height: 68,
    elevation: 0,
    backgroundColor: Colors.white,
    indicatorColor: Colors.transparent,

    labelTextStyle: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const TextStyle(
          fontFamily: 'Ubuntu',
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        );
      }
      return const TextStyle(
        fontFamily: 'Ubuntu',
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: Colors.black54,
      );
    }),

    iconTheme: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const IconThemeData(
          color: Colors.black87,
          size: 26,
        );
      }
      return const IconThemeData(
        color: Colors.black54,
        size: 24,
      );
    }),
  ),
);
