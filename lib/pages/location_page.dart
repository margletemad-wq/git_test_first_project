import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../main.dart';

const _permissionBackground = Color(0xFFF1FCFA);
const _permissionTeal = Color(0xFF05B99F);
const _permissionDark = Color(0xFF112E29);
const _permissionMuted = Color(0xFF91AAA6);
const _permissionBorder = Color(0xFFB7E9E1);

class LocationPage extends StatefulWidget {
  const LocationPage({super.key});

  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {
  bool locationAccess = true;
  bool notifications = true;

  void _continue() {
    Navigator.pushReplacementNamed(context, AppRoutes.roleSelection);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _permissionBackground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = math.min(32.0, constraints.maxWidth * .09);
            final illustrationWidth = math.min(250.0, constraints.maxWidth * .68);
            final illustrationHeight = math.min(150.0, constraints.maxHeight * .23);
            final titleSize = math.min(27.0, math.max(21.0, constraints.maxWidth * .068));
            final gap = math.max(14.0, math.min(36.0, constraints.maxHeight * .045));

            return Stack(
              children: [
                const Positioned.fill(child: _PermissionArcs()),
                SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(horizontalPadding, 22, horizontalPadding, 20),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: math.max(0.0, constraints.maxHeight - 42)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: gap),
                        _PermissionIllustration(
                          width: illustrationWidth,
                          height: illustrationHeight,
                        ),
                        SizedBox(height: gap * .35),
                        Text.rich(
                          const TextSpan(
                            children: [
                              TextSpan(text: 'Enable\n', style: TextStyle(color: _permissionDark)),
                              TextSpan(text: 'location', style: TextStyle(color: _permissionTeal)),
                            ],
                          ),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: _permissionDark,
                            fontSize: titleSize,
                            height: 1.08,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'We need your location to show\nthe best places around you',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: _permissionMuted,
                            fontSize: 9,
                            height: 1.45,
                          ),
                        ),
                        SizedBox(height: gap * 2.2),
                        _PermissionOption(
                          icon: Icons.my_location_outlined,
                          title: 'Location access',
                          subtitle: 'To find places near you',
                          enabled: locationAccess,
                          onTap: () => setState(() => locationAccess = !locationAccess),
                        ),
                        const SizedBox(height: 8),
                        _PermissionOption(
                          icon: Icons.notifications_none_rounded,
                          title: 'Notifications',
                          subtitle: 'For order updates & new places',
                          enabled: notifications,
                          onTap: () => setState(() => notifications = !notifications),
                        ),
                        SizedBox(height: gap * .9),
                        _PermissionButton(label: 'Allow & Continue', onPressed: _continue),
                        const SizedBox(height: 7),
                        GestureDetector(
                          onTap: _continue,
                          child: const Text(
                            'Maybe later',
                            style: TextStyle(
                              color: _permissionMuted,
                              fontSize: 9,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(height: gap),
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

class _PermissionIllustration extends StatelessWidget {
  const _PermissionIllustration({required this.width, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFE8FAF6).withOpacity(.90),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFA6E5DB), width: 1.5),
      ),
      child: Center(
        child: Container(
          width: math.min(128.0, width * .52),
          height: math.min(82.0, height * .58),
          decoration: BoxDecoration(
            color: const Color(0xFFECFCF9),
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: const Color(0xFFBFEDE6)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.phone_android_outlined, color: _permissionTeal, size: math.min(27.0, height * .24)),
              const SizedBox(width: 8),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.70),
                  shape: BoxShape.circle,
                  border: Border.all(color: _permissionBorder),
                ),
                child: const Icon(Icons.location_on_outlined, color: _permissionDark, size: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PermissionOption extends StatelessWidget {
  const _PermissionOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.74),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _permissionBorder),
          ),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  color: Color(0xFFE5F9F5),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: _permissionTeal, size: 16),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _permissionDark,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: _permissionMuted, fontSize: 7),
                    ),
                  ],
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 13,
                height: 13,
                decoration: BoxDecoration(
                  color: enabled ? _permissionTeal : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: enabled ? _permissionTeal : _permissionBorder,
                  ),
                ),
                child: enabled
                    ? const Icon(Icons.check, color: Colors.white, size: 9)
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PermissionButton extends StatelessWidget {
  const _PermissionButton({required this.label, required this.onPressed});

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
          backgroundColor: _permissionTeal,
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

class _PermissionArcs extends StatelessWidget {
  const _PermissionArcs();

  @override
  Widget build(BuildContext context) {
    return const CustomPaint(painter: _PermissionArcPainter());
  }
}

class _PermissionArcPainter extends CustomPainter {
  const _PermissionArcPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD7F2ED)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawArc(
      Rect.fromCircle(center: Offset(-size.width * .05, size.height * .13), radius: size.width * .34),
      .18,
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

