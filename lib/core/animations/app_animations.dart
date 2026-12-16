import 'package:flutter/material.dart';

/// Centralized animation durations and curves for Vignex Apps site.
class AppAnimations {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 350);
  static const Duration slow = Duration(milliseconds: 600);
  static const Duration extraSlow = Duration(milliseconds: 900);

  static const Curve defaultCurve = Curves.easeInOutCubic;
  static const Curve decelerate = Curves.decelerate;
  static const Curve sharp = Curves.easeInOut;
  static const Curve easeOutQuad = Curves.easeOutQuad;
}

enum SlideDirection {
  up,
  down,
  left,
  right,
}
