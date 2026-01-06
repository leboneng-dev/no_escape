import 'package:flutter/material.dart';

import 'package:no_escape/Main%20Pages/home_page.dart';
import 'package:no_escape/Main%20Pages/courses.dart';
import 'package:no_escape/Main%20Pages/analytics.dart';
import 'package:no_escape/Main%20Pages/settings.dart';
import 'package:no_escape/Main%20Pages/Sub%20Pages/menu_screen.dart';
import 'package:no_escape/Main%20Pages/Sub%20Pages/notifications_page.dart';
import 'package:no_escape/Main%20Pages/Sub%20Pages/profile_screen.dart';
import 'package:no_escape/ui/screens/practice_screen.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    CoursesPage(),
    AnalyticsPage(),
    SettingsPage(),
  ];

  // ===================== APP BAR FACTORY =====================
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    switch (_selectedIndex) {
      // -------- HOME --------
      case 0:
        return AppBar(
        // AppBar handled by theme, but explicit overrides for transparency/color if needed
        backgroundColor: colorScheme.tertiary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded, color: Color(0xFF1A73E8)),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MenuScreen()),
            );
          },
        ),
        title: Text(
          'Homotopy',
          style: theme.appBarTheme.titleTextStyle,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: Color(0xFF1A73E8)),
            onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const NotificationsPage()),
            );
          },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16, left: 8),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PracticeScreen()),
                );
              },
              child: CircleAvatar(
                radius: 18,
                backgroundColor: colorScheme.secondary.withOpacity(0.2),
              ),
            ),
          ),

        ],
      );

      // -------- COURSES --------
      case 1:
        return AppBar(
          backgroundColor: const Color(0xFF1A73E8),
          centerTitle: true,
          elevation: 0,
          title: Text(
            'Courses',
            style: theme.appBarTheme.titleTextStyle,
          ),
        );

      // -------- ANALYTICS --------
      case 2:
        return AppBar(
          backgroundColor: colorScheme.tertiary,
          elevation: 1,
          centerTitle: true,
          title:  Text(
            'Analytics',
            style: theme.appBarTheme.titleTextStyle,
          ),
        );

      // -------- SETTINGS --------
      case 3: 
        return AppBar(
       backgroundColor: colorScheme.tertiary,
        elevation: 0,
        leading: Icon(Icons.arrow_back, color: colorScheme.primary),
        title: Text(
          'Menu',
          style: theme.appBarTheme.titleTextStyle,
        ),
        centerTitle: true,
      );

      default:
        return AppBar();
    }
  }

  // ===================== BUILD =====================
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    return Scaffold(
      appBar: _buildAppBar(context),

      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          height: 70,
          backgroundColor: colorScheme.tertiary,
          indicatorColor: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF353C4E) // Your custom dark border
                : const Color.fromARGB(255, 203, 203, 203),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) { 
              if (states.contains(WidgetState.selected)) {
                return const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A73E8),
                );
              }
              return const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              );
            },
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, color: Colors.grey),
              selectedIcon:
                  Icon(Icons.home_filled, color: Color(0xFF1A73E8)),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined, color: Colors.grey),
              selectedIcon:
                  Icon(Icons.menu_book_rounded, color: Color(0xFF1A73E8)),
              label: 'Courses',
            ),
            NavigationDestination(
              icon: Icon(Icons.bar_chart, color: Colors.grey),
              selectedIcon:
                  Icon(Icons.bar_chart_rounded, color: Color(0xFF1A73E8)),
              label: 'Analytics',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined, color: Colors.grey),
              selectedIcon:
                  Icon(Icons.settings_rounded, color: Color(0xFF1A73E8)),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
