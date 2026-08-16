import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../main.dart';

const _screenBackground = Color(0xFFF1FCFA);
const _teal = Color(0xFF05B99F);
const _darkText = Color(0xFF112E29);
const _mutedText = Color(0xFF8EAAA5);

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _screenBackground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = math.min(32.0, constraints.maxWidth * .09);
            final verticalGap = math.max(18.0, math.min(48.0, constraints.maxHeight * .06));
            final logoSize = math.min(58.0, math.max(48.0, constraints.maxWidth * .16));
            final titleSize = math.min(30.0, math.max(22.0, constraints.maxWidth * .075));

            return Stack(
              children: [
                const Positioned.fill(child: _SoftArcs()),
                SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(horizontalPadding, 24, horizontalPadding, 24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: math.max(0.0, constraints.maxHeight - 48)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: verticalGap),
                        _BrandMark(size: logoSize),
                        const SizedBox(height: 10),
                        Text.rich(
                          const TextSpan(
                            children: [
                              TextSpan(text: 'Around', style: TextStyle(color: _darkText)),
                              TextSpan(text: 'U', style: TextStyle(color: _teal)),
                            ],
                          ),
                          style: TextStyle(fontSize: titleSize, fontWeight: FontWeight.w800, letterSpacing: -.6),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Discover & Order in Beni Suef',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: _mutedText, fontSize: 10, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Restaurants, cafes, pharmacies & more.\nFind nearby • Order • Track.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: _mutedText, fontSize: 9, height: 1.45),
                        ),
                        SizedBox(height: verticalGap * 2.8),
                        _ResponsiveButton(
                          label: 'Get Started',
                          onPressed: () => Navigator.pushNamed(context, AppRoutes.features),
                        ),
                        const SizedBox(height: 9),
                        GestureDetector(
                          onTap: () => Navigator.pushNamed(context, AppRoutes.signIn),
                          child: const Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(text: 'Already have an account? ', style: TextStyle(color: _mutedText)),
                                TextSpan(text: 'Sign in', style: TextStyle(color: _teal, fontWeight: FontWeight.w800)),
                              ],
                            ),
                            style: TextStyle(fontSize: 9),
                          ),
                        ),
                        SizedBox(height: verticalGap),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class FeaturesPage extends StatelessWidget {
  const FeaturesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _screenBackground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = math.min(32.0, constraints.maxWidth * .09);
            final iconSize = math.min(68.0, math.max(56.0, constraints.maxWidth * .18));
            final titleSize = math.min(25.0, math.max(19.0, constraints.maxWidth * .06));
            final verticalGap = math.max(16.0, math.min(42.0, constraints.maxHeight * .055));

            return Stack(
              children: [
                const Positioned.fill(child: _SoftArcs()),
                SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(horizontalPadding, 24, horizontalPadding, 24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: math.max(0.0, constraints.maxHeight - 48)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: verticalGap * 1.8),
                        _FeatureIcon(size: iconSize),
                        const SizedBox(height: 14),
                        Text.rich(
                          const TextSpan(
                            children: [
                              TextSpan(text: 'Find places\n', style: TextStyle(color: _darkText)),
                              TextSpan(text: 'near you', style: TextStyle(color: _teal)),
                            ],
                          ),
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: titleSize, height: 1.12, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          '12 categories · Restaurants, cafes,\npharmacies and more.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: _mutedText, fontSize: 9, height: 1.45),
                        ),
                        const SizedBox(height: 12),
                        const _FeatureDots(),
                        SizedBox(height: verticalGap * 3.5),
                        _ResponsiveButton(
                          label: 'Next →',
                          onPressed: () => Navigator.pushNamed(context, AppRoutes.location),
                        ),
                        const SizedBox(height: 8),
                        _ResponsiveOutlineButton(
                          label: 'Skip',
                          onPressed: () => Navigator.pushNamed(context, AppRoutes.roleSelection),
                        ),
                        SizedBox(height: verticalGap),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _teal,
        borderRadius: BorderRadius.circular(size * .25),
      ),
      child: Icon(Icons.location_on_outlined, color: Colors.white, size: size * .58),
    );
  }
}

class _FeatureIcon extends StatelessWidget {
  const _FeatureIcon({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFFF0FCFA),
        borderRadius: BorderRadius.circular(size * .22),
        border: Border.all(color: const Color(0xFFB5E9E0), width: 2),
      ),
      child: Icon(Icons.location_on_outlined, color: _teal, size: size * .48),
    );
  }
}

class _FeatureDots extends StatelessWidget {
  const _FeatureDots();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 15, height: 5, decoration: BoxDecoration(color: _teal, borderRadius: BorderRadius.circular(8))),
        const SizedBox(width: 4),
        Container(width: 5, height: 5, decoration: BoxDecoration(color: Color(0xFFBCECE4), borderRadius: BorderRadius.circular(8))),
        const SizedBox(width: 4),
        Container(width: 5, height: 5, decoration: BoxDecoration(color: Color(0xFFBCECE4), borderRadius: BorderRadius.circular(8))),
      ],
    );
  }
}

class _ResponsiveButton extends StatelessWidget {
  const _ResponsiveButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: _teal,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
        ),
        child: Text(label),
      ),
    );
  }
}

class _ResponsiveOutlineButton extends StatelessWidget {
  const _ResponsiveOutlineButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: _darkText,
          backgroundColor: Colors.white.withOpacity(.35),
          padding: EdgeInsets.zero,
          side: const BorderSide(color: Color(0xFFB5E9E0)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
        ),
        child: Text(label),
      ),
    );
  }
}

class _SoftArcs extends StatelessWidget {
  const _SoftArcs();

  @override
  Widget build(BuildContext context) {
    return const CustomPaint(painter: _ArcPainter());
  }
}

class _ArcPainter extends CustomPainter {
  const _ArcPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD7F2ED)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawArc(
      Rect.fromCircle(center: Offset(-size.width * .05, size.height * .12), radius: size.width * .34),
      0.18,
      1.7,
      false,
      paint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: Offset(size.width * 1.08, size.height * .88), radius: size.width * .26),
      math.pi,
      1.45,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
