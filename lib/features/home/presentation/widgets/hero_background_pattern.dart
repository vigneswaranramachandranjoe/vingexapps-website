import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Custom painter for subtle architectural grid background lines in hero section.
class HeroBackgroundPattern extends StatelessWidget {
  final Widget child;

  const HeroBackgroundPattern({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _GridPatternPainter(),
      child: child,
    );
  }
}

class _GridPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.45)
      ..strokeWidth = 1.0;

    const double step = 64.0;

    // Draw vertical architectural lines
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Draw subtle horizontal lines
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
