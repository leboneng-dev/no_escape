import 'package:flutter/material.dart';
import 'package:no_escape/features/home/auth/presentation/components/premium_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),

            // ===================== HERO / PROGRESS CARD =====================
            _glassCard(
              context: context,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Learning Progress',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '78% DOMINANCE',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            color: colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Keep going, you must always be ahead of schedule',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    height: 72,
                    width: 72,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF1363CC),
                          Color(0xFF3086F6),
                          Color(0xFF63CEFF),
                        ],
                      ),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.trending_up_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // ===================== COURSES =====================
            Text(
              'Your Courses',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 16),

            _courseCard(
              context: context,
              title: 'Calculus I',
              subtitle: 'Limits, derivatives, foundations',
              progress: 0.85,
              color: const Color(0xFF1A73E8),
            ),
            _courseCard(
              context: context,
              title: 'Calculus II',
              subtitle: 'Integrals & applications',
              progress: 0.62,
              color: const Color(0xFF673AB7),
            ),
            _courseCard(
              context: context,
              title: 'Calculus III',
              subtitle: 'Multivariable calculus',
              progress: 0.41,
              color: const Color(0xFF009688),
            ),
            _courseCard(
              context: context,
              title: 'Differential Equations',
              subtitle: 'ODEs, modeling, stability',
              progress: 0.30,
              color: const Color(0xFFFF7043),
            ),

            const SizedBox(height: 10),
            Row(
              children: [
                const Expanded(child: Divider()),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    "Explore",
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Expanded(child: Divider()),
              ],
            ),

            const SizedBox(height: 10),
            const PremiumUpgradeCard(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

Widget _courseCard({
  required BuildContext context,
  required String title,
  required String subtitle,
  required double progress,
  required Color color,
}) {
  final theme = Theme.of(context);
  final colorScheme = theme.colorScheme;
  final percentage = (progress * 100).round();

  return Container(
    margin: const EdgeInsets.only(bottom: 14),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: colorScheme.tertiary, // Uses our card color
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(theme.brightness == Brightness.dark ? 0.4 : 0.04),
          blurRadius: 16,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.secondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '$percentage%',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: color, // Remains constant (blue/purple/etc)
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: color.withOpacity(0.15),
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
    ),
  );
}

Widget _glassCard({required BuildContext context, required Widget child}) {
  final colorScheme = Theme.of(context).colorScheme;
  
  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      // Uses tertiary (which we defined as card color)
      color: colorScheme.tertiary,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(Theme.of(context).brightness == Brightness.dark ? 0.4 : 0.04),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ],
    ),
    child: child,
  );
}