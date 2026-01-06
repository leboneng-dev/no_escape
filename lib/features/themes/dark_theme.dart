import 'package:flutter/material.dart';

ThemeData darkMode = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,

  // ---- GLOBAL FONT ----
  fontFamily: 'Ubuntu',

  // ---- SCAFFOLD ----
  scaffoldBackgroundColor: const Color(0xFF010101),

  // ---- COLOR SCHEME ----
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFFFBFAFF),
    secondary: Color(0xFF9A9AA0),
    tertiary: Color(0xFF171719),
    surface: Color(0xFF010101),
    onSurface: Color(0xFFFBFAFF),
    onSurfaceVariant: Color(0xFF9A9AA0),
    surfaceContainer: Color(0xFF171719),
    inversePrimary: Colors.black,
  ),

  // ---- APP BAR ----
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF010101),
    surfaceTintColor: Colors.transparent,
    elevation: 0,
    iconTheme: IconThemeData(
      color: Color(0xFFFBFAFF),
    ),
    titleTextStyle: TextStyle(
      fontFamily: 'Ubuntu',
      color: Color(0xFFFBFAFF),
      fontSize: 18,
      fontWeight: FontWeight.w500,
    ),
  ),

  // ---- ICONS ----
  iconTheme: const IconThemeData(
    color: Color(0xFFFBFAFF),
    size: 26,
  ),

  // ---- TEXT ----
  textTheme: const TextTheme(
    bodyLarge: TextStyle(
      fontFamily: 'Ubuntu',
      color: Color(0xFFFBFAFF),
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),
    bodyMedium: TextStyle(
      fontFamily: 'Ubuntu',
      color: Color(0xFFFBFAFF),
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      fontFamily: 'Ubuntu',
      color: Color(0xFF9A9AA0),
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
  ),

  // ---- LIST TILES ----
  listTileTheme: const ListTileThemeData(
    tileColor: Color(0xFF171719),
    iconColor: Color(0xFFFBFAFF),
    titleTextStyle: TextStyle(
      fontFamily: 'Ubuntu',
      color: Color(0xFFFBFAFF),
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),
    contentPadding: EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 8,
    ),
  ),

  // ---- DIVIDERS ----
  dividerTheme: const DividerThemeData(
    color: Color(0xFF1C1C1E),
    thickness: 1,
  ),

  // ---- BOTTOM NAV (WhatsApp / Google-tier) ----
  navigationBarTheme: NavigationBarThemeData(
    height: 68,
    elevation: 0,
    backgroundColor: const Color(0xFF171719),
    indicatorColor: Colors.transparent,

    labelTextStyle: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const TextStyle(
          fontFamily: 'Ubuntu',
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFFFBFAFF),
        );
      }
      return const TextStyle(
        fontFamily: 'Ubuntu',
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: Color(0xFF9A9AA0),
      );
    }),

    iconTheme: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const IconThemeData(
          color: Color(0xFFFBFAFF),
          size: 26,
        );
      }
      return const IconThemeData(
        color: Color(0xFF9A9AA0),
        size: 24,
      );
    }),
  ),
);
