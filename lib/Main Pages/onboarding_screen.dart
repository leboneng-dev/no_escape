import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:no_escape/Main%20Components/animated_tap.dart';
import 'package:no_escape/features/home/auth/presentation/pages/auth_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<_OnboardingData> _slides = const [
  _OnboardingData(
    color: Color.fromARGB(255, 9, 93, 203),
    imagePath: 'assets/icons/slide1.png',
    title: 'Build real understanding\nnot just notes',
  ),
  _OnboardingData(
    color: Color.fromARGB(255, 215, 44, 135),
    imagePath: 'assets/icons/slide3.png',
    title: 'Visualize ideas\nas they connect',
  ),
  _OnboardingData(
    color: Color.fromARGB(255, 54, 181, 153),
    imagePath: 'assets/icons/slide2.png',
    title: 'Learn deeply,\nwithout feeling lost',
  ),
  _OnboardingData(
    color: Color.fromARGB(255, 92, 150, 47),
    imagePath: 'assets/icons/slide4.png',
    title: 'Questions or feedback?\nContact us easily',
  ),
];


  @override
  void dispose() {
    _controller.dispose(); // Always dispose controllers
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.shortestSide >= 600;
    final viewInsets = MediaQuery.of(context).padding;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Column(
          children: [
            // TOP 60% — PAGEVIEW
            Expanded(
  flex: 6,
  child: PageView.builder(
    controller: _controller,
    itemCount: _slides.length,
    onPageChanged: (index) {
      setState(() => _currentIndex = index);
    },
    itemBuilder: (context, index) {
      return Container(
        width: double.infinity,
        color: _slides[index].color,
        child: Center(
          child: SizedBox(
            width: isTablet ? 360 : 280,
            height: isTablet ? 360 : 280,
            child: Image.asset(
              _slides[index].imagePath,
              fit: BoxFit.contain,
            ),
          ),
        ),
      );
    },
  ),
),


            // BOTTOM 40% — WHITE CONTENT AREA
            Expanded(
              flex: 4,
              child: Container(
                width: double.infinity,
                color: Colors.white,
                padding: EdgeInsets.fromLTRB(
                  isTablet ? 48 : 24,
                  isTablet ? 32 : 24,
                  isTablet ? 48 : 24,
                  viewInsets.bottom > 0 ? viewInsets.bottom + 10 : 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 8),

                    // TITLE
                    Text(
                      _slides[_currentIndex].title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isTablet ? 30 : 24,
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 35),

                    // DOT INDICATOR
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_slides.length, (index) {
                        final bool isActive = index == _currentIndex;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          width: isActive ? 12 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isActive
                                ? const Color(0xFF0070E0)
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),

                    const Spacer(),

                    // LOG IN (OUTLINED)
                    AnimatedTapButton(
                      onTap: () {  },
                      child: SizedBox(
                        width: double.infinity,
                        height: isTablet ? 56 : 48,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            shape: const StadiumBorder(),
                            side: const BorderSide(color: Colors.black),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const AuthPage(startWithLogin: true),
                              ),
                            );
                          },
                          child: const Text(
                            'Log in',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // SIGN UP (SOLID BLACK)
AnimatedTapButton(
  onTap: () {  },
  child: SizedBox(
    width: double.infinity,
    height: isTablet ? 56 : 48,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        shape: const StadiumBorder(),
        elevation: 0,
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const AuthPage(startWithLogin: false),
          ),
        );
      },
      child: const Text(
        'Sign Up',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  ),
),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ---------------- MODEL ---------------- */

class _OnboardingData {
  final Color color;
  final String imagePath;
  final String title;

  const _OnboardingData({
    required this.color,
    required this.imagePath,
    required this.title,
  });
}
