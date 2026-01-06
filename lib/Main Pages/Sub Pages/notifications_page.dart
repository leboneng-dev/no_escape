import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      ),
      child: Scaffold(
        // Pulls F5F7FA from your lightMode
        backgroundColor: colorScheme.surface,

        appBar: AppBar(
          // AppBarTheme in your lightMode already handles color & elevation
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text('Notifications'),
          actions: [
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: () {},
            ),
          ],
        ),

        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // Filter Chip
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  // We use onSurface so it's black in light mode and white in dark
                  color: colorScheme.onSurface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'All',
                  style: TextStyle(
                    // We use surface so the text is the background color
                    color: colorScheme.surface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Notifications List
              _notificationItem(
                context,
                title: 'Shop with confidence',
                description:
                    'Link a credit card to keep your financial info secure when buying online.',
                time: 'Just Now',
              ),

              const SizedBox(height: 20),

              _notificationItem(
                context,
                title: 'Cash out quickly',
                description:
                    'Transfer money in minutes from PayPal right to your bank.',
                time: 'Just Now',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _notificationItem(
    BuildContext context, {
    required String title,
    required String description,
    required String time,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Brand Logo Container
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            // Logic: Use a deep navy in dark mode, light blue in light mode
            color: isDark ? const Color(0xFF1A2B4C) : const Color(0xFFE6F0FF),
          ),
          child: const Center(
            child: Text(
              'P',
              style: TextStyle(
                color: Color(0xFF0070E0), // Consistent brand blue
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(width: 14),

        // Text Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                // Using bodyLarge (black87) from your theme
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                // Using bodyMedium (black87) from your theme
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.secondary, // black54 in light mode
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                time,
                // Using labelLarge (black54) from your theme
                style: theme.textTheme.labelLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }
}