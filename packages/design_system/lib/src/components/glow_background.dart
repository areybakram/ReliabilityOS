import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';

class GlowBackground extends StatelessWidget {
  const GlowBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.black,
      child: CustomPaint(painter: _GlowPainter(), child: child),
    );
  }
}

class _GlowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    _paintGlow(
      canvas,
      center: Offset(size.width * 0.12, size.height * 0.16),
      radius: size.width * 0.85,
      color: AppColors.primary.withValues(alpha: 0.10),
    );
    _paintGlow(
      canvas,
      center: Offset(size.width * 0.92, size.height * 0.34),
      radius: size.width * 0.75,
      color: AppColors.mint.withValues(alpha: 0.055),
    );
    _paintGlow(
      canvas,
      center: Offset(size.width * 0.18, size.height * 0.92),
      radius: size.width * 0.9,
      color: AppColors.green.withValues(alpha: 0.075),
    );
  }

  void _paintGlow(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required Color color,
  }) {
    final paint = Paint()
      ..shader = ui.Gradient.radial(center, radius, [
        color,
        color.withValues(alpha: 0),
      ]);
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _GlowPainter oldDelegate) => false;
}
