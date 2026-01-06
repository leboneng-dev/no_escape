import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
          // AppBarTheme in your lightMode already handles color & elevation
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text('Menu'),
          actions: [
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: () {},
            ),
          ],
        ),
      body: ListView(
        children: [
          _SectionHeader(title: 'Manage finances', color: colorScheme.secondary),
          _MenuItem(
            icon: Icons.tune,
            title: 'Payment preferences',
            colorScheme: colorScheme,
          ),
          _MenuItem(
            icon: Icons.account_balance_outlined,
            title: 'Add banks and cards',
            colorScheme: colorScheme,
          ),
          _SectionHeader(title: 'Send and pay', color: colorScheme.secondary),
          _MenuItem(
            icon: Icons.send_outlined,
            title: 'Send to a PayPal account',
            colorScheme: colorScheme,
          ),
          _MenuItem(
            icon: Icons.description_outlined,
            title: 'Pay bills',
            colorScheme: colorScheme,
          ),
          _SectionHeader(title: 'Get paid', color: colorScheme.secondary),
          _MenuItem(
            icon: Icons.request_page_outlined,
            title: 'Request money',
            colorScheme: colorScheme,
          ),
          _MenuItem(
            icon: Icons.pie_chart_outline,
            title: 'Split the bill',
            colorScheme: colorScheme,
          ),
          _SectionHeader(title: 'Profile and support', color: colorScheme.secondary),
          _MenuItem(
            icon: Icons.person_outline,
            title: 'Your Profile',
            colorScheme: colorScheme,
          ),
          _MenuItem(
            icon: Icons.account_balance_wallet_outlined,
            title: 'Your wallet',
            colorScheme: colorScheme,
          ),
        ],
      ),
    );
  }
}

/* ---------------- SECTION HEADER ---------------- */
class _SectionHeader extends StatelessWidget {
  final String title;
  final Color color;

  const _SectionHeader({required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

/* ---------------- MENU ITEM ---------------- */
class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final ColorScheme colorScheme;

  const _MenuItem({
    required this.icon,
    required this.title,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        color: colorScheme.tertiary, // SAME as before
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          child: Row(
            children: [
              Icon(icon, size: 26, color: colorScheme.primary),
              const SizedBox(width: 16),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.chevron_right,
                color: colorScheme.primary.withOpacity(0.7),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

