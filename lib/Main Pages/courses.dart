import 'package:flutter/material.dart';
import 'package:no_escape/features/home/auth/presentation/components/expandable_course_item.dart';
import 'package:no_escape/Main%20Pages/analytics.dart';
import 'package:no_escape/Main%20Pages/settings.dart';

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        const SizedBox(height: 24),

        /// ───────── FOUNDATION ─────────
        _SectionHeader(
          title: 'Foundation',
          color: colorScheme.secondary,
        ),
        ExpandableCourseItem(
          icon: Icons.trending_up_outlined,
          title: 'Calculus 1',
          shortDescription:
              'This course builds the foundation for understanding how quantities change.',
          longDescription:
              'It emphasizes conceptual understanding alongside problem-solving techniques.',
          topics: const [
            'Functions',
            'Limits',
            'Differentiation',
            'Applications',
            'Integrals',
            'FTC',
          ],
          colorScheme: colorScheme,
          chevronPage: SettingsPage(), // navigate when chevron tapped
          onLearnMoreTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) =>   AnalyticsPage()),
            );
          },
        ),

        /// ───────── INTERMEDIATE ─────────
        _SectionHeader(
          title: 'Intermediate',
          color: colorScheme.secondary,
        ),
        ExpandableCourseItem(
          icon: Icons.functions,
          title: 'Calculus 2',
          shortDescription:
              'Extends integral and differential techniques to new problems.',
          longDescription:
              'Covers advanced integration methods and infinite series.',
          topics: const [
            'Techniques of integration',
            'Series',
            'Sequences',
            'Applications',
          ],
          colorScheme: colorScheme,
          chevronPage: SettingsPage(),
          onLearnMoreTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => AnalyticsPage()),
            );
          },
        ),
        ExpandableCourseItem(
          icon: Icons.timeline_outlined,
          title: 'Differential Equations',
          shortDescription:
              'Study equations involving derivatives and real-world systems.',
          longDescription:
              'Focuses on modeling, solution techniques, and applications.',
          topics: const [
            'First-order equations',
            'Second-order equations',
            'Laplace transforms',
            'Modeling',
          ],
          colorScheme: colorScheme,
          chevronPage: SettingsPage(),
          onLearnMoreTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => AnalyticsPage()),
            );
          },
        ),


        /// ───────── ADVANCED ─────────
        _SectionHeader(
          title: 'Advanced',
          color: colorScheme.secondary,
        ),
        ExpandableCourseItem(
          icon: Icons.grid_on_outlined,
          title: 'Linear Algebra',
          shortDescription: 'Explore vector spaces and linear transformations.',
          longDescription: 'Emphasizes matrices, systems, and geometric interpretation.',
          topics: const [
            'Vectors',
            'Matrices',
            'Eigenvalues',
            'Linear transformations',
          ],
          colorScheme: colorScheme,
          chevronPage: SettingsPage(),
          onLearnMoreTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => AnalyticsPage()),
            );
          },
        ),

      ],
    );
  }
}

/* ---------------- SECTION HEADER (MATCHES MENU UI) ---------------- */

class _SectionHeader extends StatelessWidget {
  final String title;
  final Color color;

  const _SectionHeader({
    required this.title,
    required this.color,
  });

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
