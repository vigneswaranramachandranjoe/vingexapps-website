import 'package:flutter/material.dart';
import '../responsive/responsive_breakpoints.dart';

/// Centralized spacing constants, container limits, and spacing helper widgets.
class AppSpacing {
  // Numeric Spacing Constants
  static const double xxs = 4.0;
  static const double xs = 8.0;
  static const double sm = 12.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
  static const double sectionSmall = 64.0;
  static const double section = 80.0;
  static const double sectionLarge = 120.0;

  // Max Container Dimensions
  static const double maxContentWidth = 1280.0;
  static const double maxNarrowContentWidth = 960.0;
  static const double maxHeaderWidth = 1440.0;

  // Vertical Spacers
  static const Widget vXxs = SizedBox(height: xxs);
  static const Widget vXs = SizedBox(height: xs);
  static const Widget vSm = SizedBox(height: sm);
  static const Widget vMd = SizedBox(height: md);
  static const Widget vLg = SizedBox(height: lg);
  static const Widget vXl = SizedBox(height: xl);
  static const Widget vXxl = SizedBox(height: xxl);
  static const Widget vSectionSmall = SizedBox(height: sectionSmall);
  static const Widget vSection = SizedBox(height: section);
  static const Widget vSectionLarge = SizedBox(height: sectionLarge);

  // Horizontal Spacers
  static const Widget hXxs = SizedBox(width: xxs);
  static const Widget hXs = SizedBox(width: xs);
  static const Widget hSm = SizedBox(width: sm);
  static const Widget hMd = SizedBox(width: md);
  static const Widget hLg = SizedBox(width: lg);
  static const Widget hXl = SizedBox(width: xl);
  static const Widget hXxl = SizedBox(width: xxl);

  // Responsive padding getter
  static EdgeInsets responsivePadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < ResponsiveBreakpoints.tablet) {
      return const EdgeInsets.symmetric(horizontal: 20);
    } else if (width < ResponsiveBreakpoints.laptop) {
      return const EdgeInsets.symmetric(horizontal: 32);
    } else if (width < ResponsiveBreakpoints.desktop) {
      return const EdgeInsets.symmetric(horizontal: 48);
    }
    return const EdgeInsets.symmetric(horizontal: 64);
  }

  // Responsive section vertical padding getter
  static double responsiveSectionPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < ResponsiveBreakpoints.tablet) {
      return sectionSmall;
    } else if (width < ResponsiveBreakpoints.laptop) {
      return section;
    }
    return sectionLarge;
  }
}
