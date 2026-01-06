import 'package:flutter/material.dart';

class PremiumUpgradeCard extends StatefulWidget {
  const PremiumUpgradeCard({super.key});

  @override
  State<PremiumUpgradeCard> createState() => _PremiumUpgradeCardState();
}

class _PremiumUpgradeCardState extends State<PremiumUpgradeCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<List<Color>> _gradients = [
  // 🌟 Premium / Luxury Gradients
  [const Color(0xFF2D0707), const Color(0xFFF05918)],
    
    // 2. Ruined Portal (Obsidian Black -> Portal Purple)
    [const Color(0xFF130B1C), const Color(0xFF581C87)],
    
    // 3. Piglin Barter (Dark Brown -> Gold Ingot)
    [const Color(0xFF281313), const Color(0xFFFFD528)],
    
    // 4. Crimson Forest (Netherrack Maroon -> Crimson Stem)
    [const Color.fromARGB(255, 8, 66, 13), const Color.fromARGB(255, 14, 145, 69)],

     [const Color.fromARGB(255, 29, 8, 66), const Color.fromARGB(255, 110, 14, 145)],

      [const Color.fromARGB(255, 66, 38, 8), const Color.fromARGB(255, 141, 145, 14)],

       [const Color.fromARGB(255, 43, 43, 43), const Color.fromARGB(255, 93, 96, 117)],
];


  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 300), // ⬅ much slower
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
      builder: (context, _) {
        final progress = _controller.value * _gradients.length;
        final index = progress.floor() % _gradients.length;
        final nextIndex = (index + 1) % _gradients.length;
        final t = Curves.easeInOut.transform(progress - index);


        return Container(
          margin: const EdgeInsets.symmetric(vertical: 24),
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(
                  _gradients[index][0],
                  _gradients[nextIndex][0],
                  t,
                )!,
                Color.lerp(
                  _gradients[index][1],
                  _gradients[nextIndex][1],
                  t,
                )!,
              ],
            ),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 30,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ================= BADGE =================
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'HIGHLY RECOMMENDED',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // ================= HEADLINE =================
              const Text(
                'Unlock your full potential.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Everything you need to master university mathematics.',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 18),

              // ================= FEATURES =================
              _feature('No ads. Ever.'),
              _feature('Works fully offline'),
              _feature('Unlimited questions & practice'),
              _feature('Advanced analytics & progress tracking'),
              _feature('Smart suggestions on what to focus on'),
              _feature('Access to all courses'),

              const SizedBox(height: 22),

              // ================= PRICE + CTA =================
              Row(
                children: [
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'R99',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                        TextSpan(
                          text: ' / month',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 22, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Text(
                      'Go Premium',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _feature(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_rounded,
            color: Colors.white,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
