import 'package:flutter/material.dart';

import '../core/app_theme.dart';

const setupBackground = Color(0xFFF1FCFA);
const setupTeal = Color(0xFF05B99F);
const setupDark = Color(0xFF112E29);
const setupMuted = Color(0xFF91AAA6);
const setupBorder = Color(0xFFB7E9E1);

class SetupPageScaffold extends StatelessWidget {
  const SetupPageScaffold({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: setupBackground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth < 420 ? 22.0 : 32.0;
            return Stack(
              children: [
                const Positioned.fill(child: _SetupArcs()),
                SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(horizontalPadding, 18, horizontalPadding, 20),
                  child: child,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class SetupStepHeader extends StatelessWidget {
  const SetupStepHeader({super.key, required this.step, required this.total});

  final int step;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'STEP $step OF $total',
          style: const TextStyle(color: setupMuted, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: .6),
        ),
        const SizedBox(height: 9),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Row(
            children: List.generate(
              total,
                  (index) => Expanded(
                child: Container(
                  height: 4,
                  margin: EdgeInsets.only(right: index == total - 1 ? 0 : 3),
                  color: index < step ? setupTeal : const Color(0xFFBDECE5),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class SetupTitle extends StatelessWidget {
  const SetupTitle({super.key, required this.firstLine, required this.secondLine, this.description});

  final String firstLine;
  final String secondLine;
  final String? description;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: '$firstLine\n', style: const TextStyle(color: setupDark)),
              TextSpan(text: secondLine, style: const TextStyle(color: setupTeal)),
            ],
          ),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 21, height: 1.12, fontWeight: FontWeight.w800),
        ),
        if (description != null) ...[
          const SizedBox(height: 8),
          Text(
            description!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: setupMuted, fontSize: 9, height: 1.4),
          ),
        ],
      ],
    );
  }
}

class SetupPrimaryButton extends StatelessWidget {
  const SetupPrimaryButton({super.key, required this.label, required this.onPressed});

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
          backgroundColor: setupTeal,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
        ),
        child: Text(label),
      ),
    );
  }
}

class SetupOutlineButton extends StatelessWidget {
  const SetupOutlineButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: setupDark,
          backgroundColor: Colors.white.withOpacity(.42),
          padding: EdgeInsets.zero,
          side: const BorderSide(color: setupBorder),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
        ),
        child: Text(label),
      ),
    );
  }
}

class SetupField extends StatelessWidget {
  const SetupField({super.key, required this.label, required this.hint, this.icon, this.controller,  this.value});

  final String label;
  final String hint;
  final IconData? icon;
  final TextEditingController? controller;

  final dynamic value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: setupDark, fontSize: 9, fontWeight: FontWeight.w800)),
        const SizedBox(height: 5),
        SizedBox(
          height: 43,
          child: TextField(
            controller: controller,
            style: const TextStyle(color: setupDark, fontSize: 10, fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: setupMuted, fontSize: 9),
              prefixIcon: icon == null ? null : Icon(icon, size: 15, color: setupTeal),
              suffixIcon: hint == 'Select your area' || hint == 'Restaurant' ? const Icon(Icons.keyboard_arrow_down_rounded, size: 16, color: setupMuted) : null,
              contentPadding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
              filled: true,
              fillColor: Colors.white.withOpacity(.76),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(11), borderSide: const BorderSide(color: setupBorder)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(11), borderSide: const BorderSide(color: setupBorder)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(11), borderSide: const BorderSide(color: setupTeal, width: 1.4)),
            ),
          ),
        ),
      ],
    );
  }
}

class _SetupArcs extends StatelessWidget {
  const _SetupArcs();

  @override
  Widget build(BuildContext context) => const CustomPaint(painter: _SetupArcPainter());
}

class _SetupArcPainter extends CustomPainter {
  const _SetupArcPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD7F2ED)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawArc(Rect.fromCircle(center: Offset(-size.width * .05, size.height * .13), radius: size.width * .34), .18, 1.7, false, paint);
    canvas.drawArc(Rect.fromCircle(center: Offset(size.width * 1.08, size.height * .88), radius: size.width * .26), 3.14, 1.45, false, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
