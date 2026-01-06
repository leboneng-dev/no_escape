import 'package:flutter/material.dart';
import 'package:no_escape/Main%20Components/theme_controller.dart';
import 'package:provider/provider.dart';

class LanguageSettingsPage extends StatefulWidget {
  const LanguageSettingsPage({super.key});

  @override
  State<LanguageSettingsPage> createState() => _ThemeSettingsPageState();
}

class _ThemeSettingsPageState extends State<LanguageSettingsPage> {
  late ThemeMode _selected;

  @override
  void initState() {
    super.initState();
    _selected = context.read<AppThemeController>().mode;
  }

  Widget _themeOption({
    required String title,
    required ThemeMode mode,
    required IconData icon,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final isSelected = _selected == mode;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: GestureDetector(
        onTap: () => setState(() => _selected = mode),
        child: Container(
          color: colorScheme.tertiary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          child: Row(
            children: [
              Icon(icon, color: colorScheme.primary),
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
              if (isSelected)
                Icon(
                  Icons.check_circle,
                  color: colorScheme.primary,
                  size: 22,
                ),
              if (!isSelected)
                Icon(
                  Icons.check_circle_outline,
                  color: colorScheme.primary.withOpacity(0.7),
                ),
            ],
          ),
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorScheme.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Language Settings',
          style: theme.appBarTheme.titleTextStyle ??
              TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colorScheme.primary,
              ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          _SectionHeader(title: 'Choose your language', color: colorScheme.secondary),
          _themeOption(title: 'English', mode: ThemeMode.light, icon: Icons.language_outlined),
          _themeOption(title: 'System Default', mode: ThemeMode.system, icon: Icons.settings),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text("At this time, our system supports only the language listed above.")
          ),
          const SizedBox(height: 16),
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
