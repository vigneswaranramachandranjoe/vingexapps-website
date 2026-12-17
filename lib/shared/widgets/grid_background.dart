import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// White background with a light grid and a purple glow on the right.
class GridBackground extends StatelessWidget {
  final Widget? child;

  const GridBackground({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _GridBackgroundPainter(),
      child: child,
    );
  }
}

class _GridBackgroundPainter extends CustomPainter {
  const _GridBackgroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final area = Offset.zero & size;

    // White base
    canvas.drawRect(area, Paint()..color = Colors.white);

    // Purple glow: 800px radius, centred on the right edge, 200px from the top
    canvas.drawRect(
      area,
      Paint()
        ..shader = ui.Gradient.radial(
          Offset(size.width, 200),
          800,
          const [Color(0xFFD5C5FF), Color(0x00D5C5FF)],
        ),
    );

    // Grid: 96 x 64 cells with 1px lines
    final line = Paint()..color = const Color(0xFFF0F0F0);
    for (double x = 0; x < size.width; x += 96) {
      canvas.drawRect(Rect.fromLTWH(x, 0, 1, size.height), line);
    }
    for (double y = 0; y < size.height; y += 64) {
      canvas.drawRect(Rect.fromLTWH(0, y, size.width, 1), line);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
