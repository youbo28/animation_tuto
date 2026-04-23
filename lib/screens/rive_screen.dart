import 'package:flutter/material.dart';
import 'package:rive/rive.dart' hide LinearGradient;
import 'package:google_fonts/google_fonts.dart';

class RiveScreen extends StatefulWidget {
  const RiveScreen({super.key});

  @override
  State<RiveScreen> createState() => _RiveScreenState();
}

class _RiveScreenState extends State<RiveScreen> {
  StateMachineController? _stateMachineController;
  SMITrigger? _tapTrigger;
  SMIBool? _isFloating;
  RiveAnimationController? _simpleController;
  bool _useStateMachine = true;

  void _onRiveInit(Artboard artboard) {
    // --- Try State Machine first ---
    final ctrl = StateMachineController.fromArtboard(
      artboard,
      'State Machine 1', // ← change to YOUR state machine name
    );

    if (ctrl != null) {
      artboard.addController(ctrl);
      setState(() {
        _stateMachineController = ctrl;

        // Grab inputs — these depend on YOUR rive file's inputs
        // Common names: 'Tap', 'Hover', 'isActive', 'trigger'
        _tapTrigger = ctrl.findInput<bool>('Tap') as SMITrigger?;
        _isFloating = ctrl.findInput<bool>('isFloating') as SMIBool?;
      });
    } else {
      // Fallback: looping simple animation
      setState(() => _useStateMachine = false);
      final simple = SimpleAnimation(
        'idle', // ← change to YOUR animation name
        autoplay: true,
      );
      artboard.addController(simple);
      _simpleController = simple;
    }
  }

  void _handleTap() {
    if (_tapTrigger != null) {
      _tapTrigger!.fire(); // fires the trigger input
    } else if (_isFloating != null) {
      _isFloating!.value = !_isFloating!.value; // toggles bool input
    }
  }

  @override
  void dispose() {
    _stateMachineController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF0A2040), Color(0xFF080B1A)],
            ),
          ),
        ),

        Positioned.fill(child: _StarField()),

        SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 48),

              Text(
                'RIVE',
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 13,
                  letterSpacing: 8,
                  color: const Color(0xFFD4AF37),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Interactive',
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 42,
                  color: Colors.white,
                  fontWeight: FontWeight.w300,
                  height: 1,
                ),
              ),

              const SizedBox(height: 12),

              // State machine status badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _useStateMachine
                      ? const Color(0xFFD4AF37).withOpacity(0.15)
                      : Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _useStateMachine
                        ? const Color(0xFFD4AF37).withOpacity(0.4)
                        : Colors.white12,
                  ),
                ),
                child: Text(
                  _useStateMachine ? '✦ State Machine Active' : '⟳ Simple Loop',
                  style: GoogleFonts.cormorantGaramond(
                    color: _useStateMachine
                        ? const Color(0xFFD4AF37)
                        : Colors.white38,
                    fontSize: 12,
                    letterSpacing: 2,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Tappable animation area
              Expanded(
                child: GestureDetector(
                  onTap: _handleTap,
                  child: RiveAnimation.asset(
                    'assets/animations/astronaut.riv',
                    fit: BoxFit.contain,
                    onInit: _onRiveInit,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Interactive buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _GoldButton(label: 'TAP TRIGGER', onTap: _handleTap),
                  const SizedBox(width: 12),
                  if (_isFloating != null)
                    _GoldButton(
                      label: 'TOGGLE',
                      onTap: () => setState(() {
                        _isFloating!.value = !_isFloating!.value;
                      }),
                    ),
                ],
              ),

              const SizedBox(height: 16),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  _useStateMachine
                      ? 'Tap the character or buttons to trigger state changes'
                      : 'No state machine found — playing loop.\nCheck your .riv file\'s state machine name.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.cormorantGaramond(
                    color: Colors.white30,
                    fontSize: 13,
                    letterSpacing: 0.5,
                    height: 1.6,
                  ),
                ),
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
