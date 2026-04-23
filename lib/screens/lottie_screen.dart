import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:google_fonts/google_fonts.dart';

class LottieScreen extends StatefulWidget {
  const LottieScreen({super.key});

  @override
  State<LottieScreen> createState() => _LottieScreenState();
}

class _LottieScreenState extends State<LottieScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isPlaying = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Luxury background
        Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -0.3),
              radius: 1.2,
              colors: [Color(0xFF1A1040), Color(0xFF080B1A)],
            ),
          ),
        ),

        // Star dots (decorative)
        Positioned.fill(child: _StarField()),

        // Content
        SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 48),

              // Label
              Text(
                'LOTTIE',
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 13,
                  letterSpacing: 8,
                  color: const Color(0xFFD4AF37),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Astronaut',
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 42,
                  color: Colors.white,
                  fontWeight: FontWeight.w300,
                  height: 1,
                ),
              ),

              const SizedBox(height: 48),

              // Animation
              Expanded(
                child: Lottie.asset(
                  'assets/animations/astronaut.json',
                  controller: _controller,
                  onLoaded: (composition) {
                    _controller
                      ..duration = composition.duration
                      ..repeat();
                  },
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 32),

              // Controls
              _GoldButton(
                label: _isPlaying ? 'PAUSE' : 'PLAY',
                onTap: () {
                  setState(() {
                    _isPlaying = !_isPlaying;
                    _isPlaying ? _controller.repeat() : _controller.stop();
                  });
                },
              ),

              const SizedBox(height: 16),

              // Speed controls
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [0.5, 1.0, 1.5, 2.0].map((speed) {
                  return GestureDetector(
                    onTap: () {
                      setState(() => _controller.value = 0);
                      _controller
                        ..stop()
                        ..repeat();
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.white.withOpacity(0.15),
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '${speed}x',
                        style: GoogleFonts.cormorantGaramond(
                          color: Colors.white60,
                          fontSize: 13,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 48),
            ],
          ),
        ),
      ],
    );
  }
}

class _GoldButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _GoldButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFD4AF37), width: 1),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          label,
          style: GoogleFonts.cormorantGaramond(
            color: const Color(0xFFD4AF37),
            fontSize: 13,
            letterSpacing: 4,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _StarField extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _StarPainter());
  }
}

class _StarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    final stars = [
      [0.1, 0.05],
      [0.9, 0.1],
      [0.3, 0.15],
      [0.7, 0.08],
      [0.5, 0.2],
      [0.15, 0.3],
      [0.85, 0.25],
      [0.6, 0.35],
      [0.2, 0.45],
      [0.75, 0.5],
      [0.4, 0.55],
      [0.95, 0.6],
      [0.05, 0.7],
      [0.55, 0.75],
      [0.3, 0.85],
      [0.8, 0.9],
    ];
    for (final s in stars) {
      paint.color = Colors.white.withOpacity(0.2 + (s[0] * 0.4));
      canvas.drawCircle(
        Offset(size.width * s[0], size.height * s[1]),
        s[1] * 3,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
