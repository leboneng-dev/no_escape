import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:no_escape/Main%20Pages/Sub%20Pages/edit_profile_page.dart';
import 'package:no_escape/Main%20Pages/settings.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
        // Dynamic background (surface uses your theme's grey or black)
        backgroundColor: colorScheme.surface,
        appBar: AppBar(
          backgroundColor: colorScheme.tertiary,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: colorScheme.primary),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'Profile',
            style: TextStyle(
              color: colorScheme.primary, 
              fontWeight: FontWeight.bold
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const ProfileHeaderCard(),
              const SizedBox(height: 24),
              const LogoutButton(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileHeaderCard extends StatelessWidget {
  const ProfileHeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        // Use container/surface colors instead of white
        color: isDarkMode(context) ? const Color(0xFF1C1C1E) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.dividerTheme.color ?? Colors.transparent),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 160, 
            width: double.infinity,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(0)),
              child: const PremiumWavePainter(), 
            ),
          ),
          
          Transform.translate(
            offset: const Offset(0, -40),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 45,
                        backgroundColor: isDarkMode(context) ? const Color(0xFF1C1C1E) : Colors.white,
                        child: const CircleAvatar(
                          radius: 42,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: isDarkMode(context) ? const Color(0xFF2C2C2E) : Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: const [BoxShadow(blurRadius: 2, color: Colors.black26)],
                          ),
                          child: Icon(Icons.edit_outlined, size: 16, color: colorScheme.primary),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Leboneng Qhena',
                    style: TextStyle(
                      fontSize: 20, 
                      fontWeight: FontWeight.bold, 
                      color: colorScheme.primary
                    ),
                  ),
                  const Text(
                    'Premium',
                    style: TextStyle(color: Color(0xFF0070E0), fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'University of Cape Town',
                    style: TextStyle(color: colorScheme.secondary, fontSize: 14),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: _buildOutlineButton(
                          context,
                          Icons.person_outline,
                          'Personal info',  
                          onTap: () { 
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const EditProfileScreen()),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildOutlineButton(
                          context,
                          Icons.settings_outlined,
                          'Settings',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const SettingsPage()),
                            );
                          },
                        ),
                      ),
                    ],

                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool isDarkMode(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

  Widget _buildOutlineButton(
    BuildContext context,
    IconData icon,
    String label, {
    VoidCallback? onTap, // optional callback
  }) {
      final colorScheme = Theme.of(context).colorScheme;
      
      return OutlinedButton.icon(
        onPressed: onTap, // use the passed callback
        icon: Icon(icon, color: colorScheme.primary, size: 20),
        label: Text(label, style: TextStyle(color: colorScheme.primary)),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          side: BorderSide(
            color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF171719)
                : Colors.grey.shade300,
          ),
        ),
      );
    }

}

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: Icon(Icons.logout, color: colorScheme.primary),
        label: Text(
          'Log out', 
          style: TextStyle(
            color: colorScheme.primary, 
            fontSize: 15, 
            fontWeight: FontWeight.bold
          )
        ),
        style: ElevatedButton.styleFrom(
          // In Dark mode, make the button slightly lighter than the background
          backgroundColor: theme.brightness == Brightness.dark 
              ? const Color(0xFF1C1C1E) 
              : Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
            side: BorderSide(
            color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF1C1C1E)// Your custom dark border
                : Colors.grey.shade300,    // Your custom light border
          ),
          ),
        ),
      ),
    );
  }
}

class PremiumWavePainter extends StatefulWidget {
  const PremiumWavePainter({super.key});

  @override
  State<PremiumWavePainter> createState() => _PremiumWavePainterState();
}

class _PremiumWavePainterState extends State<PremiumWavePainter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: double.infinity,
          height: 160,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(255, 9, 43, 129), // Deep Blue
                Color.fromARGB(255, 17, 51, 132), // Mid Blue
                Color.fromARGB(255, 9, 43, 129), // Lighter Blue (still premium)
              ],
            ),
          ),
          child: CustomPaint(
            painter: PremiumShapePainter(_controller.value),
          ),
        );
      },
    );
  }
}

class PremiumShapePainter extends CustomPainter {
  final double progress;
  PremiumShapePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.8);

    for (int i = 1; i <= 4; i++) {
      final wavePaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10 + i * 2
        ..shader = LinearGradient(
          colors: [
            Colors.white.withOpacity(0.05 + 0.05 * i),
            Colors.white.withOpacity(0.0),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

      final path = Path();
      for (double x = 0; x <= size.width; x++) {
        double y = 20 * i * math.sin((x / size.width * math.pi * 2) + progress * 2 * math.pi) +
            30 * i;
        if (x == 0) {
          path.moveTo(x, size.height - y);
        } else {
          path.lineTo(x, size.height - y);
        }
      }
      canvas.drawPath(path, wavePaint);
    }

  
  }

  @override
  bool shouldRepaint(PremiumShapePainter oldDelegate) =>
      oldDelegate.progress != progress;
}