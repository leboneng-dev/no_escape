import 'package:flutter/material.dart';

/// ---------------- SECTION HEADER ----------------

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: colorScheme.secondary,
        ),
      ),
    );
  }
}

/// ---------------- NORMAL MENU ITEM ----------------

class MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final ColorScheme colorScheme;
  final VoidCallback? onTap;

  const MenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.colorScheme,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Material(
        color: Colors.transparent, // does NOT change UI
        child: InkWell(
          onTap: onTap,
          child: Container(
            color: colorScheme.tertiary,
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
      ),
    );
  }
}

/// -------- MENU ITEM WITH TRAILING TEXT (e.g., version) --------

class MenuItemWithTrailingText extends StatelessWidget {
  final IconData icon;
  final String title;
  final String trailingText;
  final ColorScheme colorScheme;
  final VoidCallback? onTap;

  const MenuItemWithTrailingText({
    super.key,
    required this.icon,
    required this.title,
    required this.trailingText,
    required this.colorScheme,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Material(
        color: Colors.transparent, // does NOT change UI
        child: InkWell(
          onTap: onTap,
          child: Container(
            color: colorScheme.tertiary,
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
                Text(
                  trailingText,
                  style: TextStyle(
                    color: colorScheme.primary.withOpacity(0.8),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.chevron_right,
                  color: colorScheme.primary.withOpacity(0.7),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
