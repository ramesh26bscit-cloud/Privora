import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'privacy_policy_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final AnimationController _pulseController;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onGetStarted() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const _Background(),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxHeight < 680;
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: compact ? 12 : 24,
                      ),
                      child: FadeTransition(
                        opacity: _fade,
                        child: SlideTransition(
                          position: _slide,
                          child: Column(
                            children: [
                              SizedBox(
                                height: compact ? 14 : constraints.maxHeight * 0.05,
                              ),
                              _LogoMark(pulse: _pulseController),
                              SizedBox(height: compact ? 22 : 34),
                              const Text(
                                'DIGITAL PRIVACY',
                                style: TextStyle(
                                  color: Color(0xFF7FFFD4),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 4,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                'Your Shield in a\nConnected World',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: compact ? 30 : 34,
                                  fontWeight: FontWeight.w800,
                                  height: 1.15,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 18),
                              Text(
                                'Take control of your data with powerful tools built to protect your identity, secure your devices, and keep you private.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.72),
                                  fontSize: 15,
                                  height: 1.6,
                                ),
                              ),
                              SizedBox(height: compact ? 22 : 28),
                              const Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                alignment: WrapAlignment.center,
                                children: [
                                  _FeatureChip(icon: Icons.lock_outline, label: 'Encrypted'),
                                  _FeatureChip(icon: Icons.visibility_off_outlined, label: 'Anonymous'),
                                  _FeatureChip(icon: Icons.shield_outlined, label: 'Protected'),
                                ],
                              ),
                              SizedBox(height: compact ? 28 : constraints.maxHeight * 0.07),
                              _GetStartedButton(
                                pulse: _pulseController,
                                onPressed: _onGetStarted,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Privacy first. No account required.',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.45),
                                  fontSize: 12,
                                  letterSpacing: 0.3,
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => const PrivacyPolicyScreen(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'Read Privacy Policy',
                                  style: TextStyle(
                                    color: Color(0xFF7FFFD4),
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              SizedBox(height: compact ? 6 : constraints.maxHeight * 0.02),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _GetStartedButton extends StatelessWidget {
  final Animation<double> pulse;
  final VoidCallback onPressed;
  const _GetStartedButton({required this.pulse, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulse,
      builder: (context, _) {
        final glow = 0.28 + 0.12 * math.sin(pulse.value * math.pi * 2);
        return SizedBox(
          width: double.infinity,
          height: 56,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFF00E5A0), Color(0xFF00B8D4)],
              ),
              border: Border.all(color: const Color(0xFFB2FFE7).withOpacity(0.35)),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00E5A0).withOpacity(glow),
                  blurRadius: 26,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                foregroundColor: const Color(0xFF062A1E),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Get Started',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward_rounded, size: 22),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Background extends StatelessWidget {
  const _Background();

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF050D1A),
                Color(0xFF0A1F2E),
                Color(0xFF071A14),
              ],
              stops: [0.0, 0.55, 1.0],
            ),
          ),
        ),
        Positioned(
          top: -120,
          right: -80,
          child: _GlowOrb(
            size: 320,
            color: const Color(0xFF00E5A0).withOpacity(0.18),
          ),
        ),
        Positioned(
          bottom: 120,
          left: -100,
          child: _GlowOrb(
            size: 280,
            color: const Color(0xFF00B8D4).withOpacity(0.14),
          ),
        ),
        Positioned(
          top: 260,
          left: -40,
          child: _GlowOrb(
            size: 160,
            color: const Color(0xFF7C4DFF).withOpacity(0.10),
          ),
        ),
        const Positioned.fill(child: _GridOverlay()),
        const Positioned.fill(child: _NetworkOverlay()),
      ],
    );
  }
}

class _GlowOrb extends StatelessWidget {
  final double size;
  final Color color;
  const _GlowOrb({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, color.withOpacity(0.0)]),
      ),
    );
  }
}

class _GridOverlay extends StatelessWidget {
  const _GridOverlay();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _GridPainter());
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF00E5A0).withOpacity(0.05)
      ..strokeWidth = 1;
    const gap = 36.0;
    for (double x = 0; x < size.width; x += gap) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += gap) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _NetworkOverlay extends StatelessWidget {
  const _NetworkOverlay();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _NetworkPainter());
  }
}

class _NetworkPainter extends CustomPainter {
  static const _nodes = <Offset>[
    Offset(0.10, 0.14),
    Offset(0.24, 0.09),
    Offset(0.82, 0.12),
    Offset(0.91, 0.27),
    Offset(0.08, 0.55),
    Offset(0.19, 0.78),
    Offset(0.86, 0.72),
    Offset(0.74, 0.88),
    Offset(0.33, 0.92),
  ];
  static const _links = <List<int>>[
    [0, 1],
    [2, 3],
    [4, 5],
    [6, 7],
    [7, 8],
    [1, 2],
    [5, 8],
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final points = _nodes
        .map((n) => Offset(n.dx * size.width, n.dy * size.height))
        .toList();

    final linePaint = Paint()
      ..color = const Color(0xFF00E5A0).withOpacity(0.08)
      ..strokeWidth = 1;
    for (final link in _links) {
      canvas.drawLine(points[link[0]], points[link[1]], linePaint);
    }

    final dotPaint = Paint()..color = const Color(0xFF7FFFD4).withOpacity(0.25);
    for (final p in points) {
      canvas.drawCircle(p, 2.2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LogoMark extends StatelessWidget {
  final Animation<double> pulse;
  const _LogoMark({required this.pulse});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulse,
      builder: (context, _) {
        final floatY = math.sin(pulse.value * math.pi * 2) * 5;
        return SizedBox(
          width: 176,
          height: 176,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 176,
                height: 176,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF00E5A0).withOpacity(0.20),
                      const Color(0xFF00E5A0).withOpacity(0.0),
                    ],
                  ),
                ),
              ),
              _PulseRing(phase: pulse.value, size: 116),
              _PulseRing(phase: (pulse.value + 0.5) % 1.0, size: 116),
              Container(
                width: 136,
                height: 136,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF00E5A0).withOpacity(0.25),
                    width: 1.2,
                  ),
                ),
              ),
              Transform.translate(
                offset: Offset(0, floatY),
                child: Container(
                  width: 108,
                  height: 108,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF0F2A2A), Color(0xFF091A1F)],
                    ),
                    border: Border.all(
                      color: const Color(0xFF00E5A0).withOpacity(0.5),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00E5A0).withOpacity(0.25),
                        blurRadius: 30,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Center(child: _ShieldIcon()),
                ),
              ),
              const Positioned(top: 10, right: 18, child: _Dot(color: Color(0xFF00E5A0))),
              const Positioned(bottom: 18, left: 12, child: _Dot(color: Color(0xFF00B8D4))),
            ],
          ),
        );
      },
    );
  }
}

class _PulseRing extends StatelessWidget {
  final double phase;
  final double size;
  const _PulseRing({required this.phase, required this.size});

  @override
  Widget build(BuildContext context) {
    final diameter = size + phase * 64;
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF00E5A0).withOpacity((1 - phase) * 0.35),
          width: 1.4,
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;
  final double size;
  const _Dot({required this.color, this.size = 6});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: color.withOpacity(0.8), blurRadius: 8)],
      ),
    );
  }
}

class _ShieldIcon extends StatelessWidget {
  const _ShieldIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      height: 64,
      child: CustomPaint(painter: _ShieldPainter()),
    );
  }
}

class _ShieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final shieldPath = Path()
      ..moveTo(w * 0.5, 0)
      ..lineTo(w, h * 0.22)
      ..lineTo(w, h * 0.58)
      ..quadraticBezierTo(w, h * 0.82, w * 0.5, h)
      ..quadraticBezierTo(0, h * 0.82, 0, h * 0.58)
      ..lineTo(0, h * 0.22)
      ..close();

    final fillPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF00E5A0), Color(0xFF00A3A3)],
      ).createShader(Rect.fromLTWH(0, 0, w, h))
      ..style = PaintingStyle.fill;
    canvas.drawPath(shieldPath, fillPaint);

    final borderPaint = Paint()
      ..color = const Color(0xFFB2FFE7).withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawPath(shieldPath, borderPaint);

    final lockBody = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.58),
        width: w * 0.34,
        height: h * 0.24,
      ),
      const Radius.circular(4),
    );
    canvas.drawRRect(lockBody, Paint()..color = const Color(0xFFEFFFFA));

    final shackle = Path()
      ..moveTo(w * 0.38, h * 0.46)
      ..lineTo(w * 0.38, h * 0.38)
      ..quadraticBezierTo(w * 0.38, h * 0.26, w * 0.5, h * 0.26)
      ..quadraticBezierTo(w * 0.62, h * 0.26, w * 0.62, h * 0.38)
      ..lineTo(w * 0.62, h * 0.46);
    canvas.drawPath(
      shackle,
      Paint()
        ..color = const Color(0xFFEFFFFA)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.2
        ..strokeCap = StrokeCap.round,
    );

    canvas.drawCircle(Offset(w * 0.5, h * 0.58), 2.4, Paint()..color = const Color(0xFF00A37A));
    canvas.drawRect(
      Rect.fromCenter(center: Offset(w * 0.5, h * 0.625), width: 2.2, height: 5),
      Paint()..color = const Color(0xFF00A37A),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FeatureChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.22)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: const Color(0xFF7FFFD4)),
          const SizedBox(width: 7),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFD7FFF1),
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
