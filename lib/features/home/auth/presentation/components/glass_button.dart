import 'dart:ui';
import 'package:flutter/material.dart';

class GlassIconButtonCard extends StatelessWidget {
  final String imagePath;
  final VoidCallback onTap;
  final double size;
  final Color? iconColor;

  const GlassIconButtonCard({
    super.key,
    required this.imagePath,
    required this.onTap,
    this.size = 80,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            height: size,
            width: size+80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white.withOpacity(isDark ? 0.08 : 0.90),
              border: Border.all(
                color: Theme.of(context).brightness == Brightness.dark
                ? const Color.fromARGB(255, 39, 39, 41) // Your custom dark border
                : Colors.grey.shade300,
              ),
            ),
            child: Center(
              child: Image.asset(
                imagePath,
                height: size * 0.45,
                width: size * 0.45,
                color: iconColor, // null = original logo color
              ),
            ),
          ),
        ),
      ),
    );
  }
}
