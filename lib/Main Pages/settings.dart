import 'package:flutter/material.dart';
import 'package:no_escape/Main%20Pages/Sub%20Pages/language_settings_page.dart';
import 'package:no_escape/Main%20Pages/Sub%20Pages/notification_settings_page.dart';
import 'package:no_escape/Main%20Pages/Sub%20Pages/theme_settings_page.dart';
import 'package:no_escape/Main%20Components/section_header_menu_item.dart';


class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      color: colorScheme.surface, // same background as MenuScreen
      child: ListView(
        children: [
          const SectionHeader(title: 'Preferences'),
          MenuItem(
            icon: Icons.color_lens_outlined,
            title: 'Theme',
            colorScheme: colorScheme,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const ThemeSettingsPage(),
                ),
              );
            }, // LanguageSettingsPage
          ),
          MenuItem(
            icon: Icons.language_outlined,
            title: 'Language Setting',
            colorScheme: colorScheme,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const LanguageSettingsPage(),
                ),
              );
            }, // NotificationSettingsPage
          ),
          MenuItem(
            icon: Icons.notifications_outlined,
            title: 'Notification Setting',
            colorScheme: colorScheme,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const NotificationSettingsPage(),
                ),
              );
            }, 
          ),

          const SectionHeader(title: 'About App'),
          MenuItemWithTrailingText(
            icon: Icons.info_outline,
            title: 'About Homotopy',
            trailingText: 'v1.0.0',
            colorScheme: colorScheme,
          ),

          const SectionHeader(title: 'Legal & privacy'),
          MenuItem(
            icon: Icons.article_outlined,
            title: 'Terms of Use',
            colorScheme: colorScheme,
          ),
          MenuItem(
            icon: Icons.lock_outline,
            title: 'Privacy Policy',
            colorScheme: colorScheme,
          ),
          MenuItem(
            icon: Icons.people_outline,
            title: 'About Us',
            colorScheme: colorScheme,
          ),
        ],
      ),
    );
  }
}
