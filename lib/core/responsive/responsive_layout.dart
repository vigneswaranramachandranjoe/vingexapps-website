import 'package:flutter/material.dart';
import 'responsive_breakpoints.dart';

/// Builder widget that selects layout based on available width constraints.
class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? laptop;
  final Widget desktop;
  final Widget? largeDesktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.laptop,
    required this.desktop,
    this.largeDesktop,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width >= ResponsiveBreakpoints.largeDesktop && largeDesktop != null) {
          return largeDesktop!;
        } else if (width >= ResponsiveBreakpoints.desktop) {
          return desktop;
        } else if (width >= ResponsiveBreakpoints.laptop) {
          return laptop ?? desktop;
        } else if (width >= ResponsiveBreakpoints.tablet) {
          return tablet ?? laptop ?? desktop;
        } else {
          return mobile;
        }
      },
    );
  }
}
