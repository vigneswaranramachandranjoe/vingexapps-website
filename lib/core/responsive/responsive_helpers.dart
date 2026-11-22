import 'package:flutter/material.dart';
import '../theme/app_spacing.dart';
import 'responsive_breakpoints.dart';

/// Extension methods on BuildContext for responsive utilities.
extension ResponsiveContextX on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  ResponsiveDeviceType get deviceType {
    final width = screenWidth;
    if (width < ResponsiveBreakpoints.tablet) {
      return ResponsiveDeviceType.mobile;
    } else if (width < ResponsiveBreakpoints.laptop) {
      return ResponsiveDeviceType.tablet;
    } else if (width < ResponsiveBreakpoints.desktop) {
      return ResponsiveDeviceType.laptop;
    } else if (width < ResponsiveBreakpoints.largeDesktop) {
      return ResponsiveDeviceType.desktop;
    } else {
      return ResponsiveDeviceType.largeDesktop;
    }
  }

  bool get isMobile => screenWidth < ResponsiveBreakpoints.tablet;
  bool get isTablet => screenWidth >= ResponsiveBreakpoints.tablet && screenWidth < ResponsiveBreakpoints.laptop;
  bool get isLaptop => screenWidth >= ResponsiveBreakpoints.laptop && screenWidth < ResponsiveBreakpoints.desktop;
  bool get isDesktop => screenWidth >= ResponsiveBreakpoints.desktop && screenWidth < ResponsiveBreakpoints.largeDesktop;
  bool get isLargeDesktop => screenWidth >= ResponsiveBreakpoints.largeDesktop;

  EdgeInsets get responsivePadding => AppSpacing.responsivePadding(this);
  double get responsiveSectionPadding => AppSpacing.responsiveSectionPadding(this);

  /// Selects a value based on the current responsive breakpoint.
  T responsiveValue<T>({
    required T mobile,
    T? tablet,
    T? laptop,
    required T desktop,
    T? largeDesktop,
  }) {
    final width = screenWidth;
    if (width >= ResponsiveBreakpoints.largeDesktop && largeDesktop != null) {
      return largeDesktop;
    } else if (width >= ResponsiveBreakpoints.desktop) {
      return desktop;
    } else if (width >= ResponsiveBreakpoints.laptop && laptop != null) {
      return laptop;
    } else if (width >= ResponsiveBreakpoints.tablet && tablet != null) {
      return tablet;
    } else {
      return mobile;
    }
  }

  /// Calculates grid column count based on screen size.
  int responsiveColumnCount({
    int mobile = 1,
    int tablet = 2,
    int laptop = 3,
    int desktop = 4,
  }) {
    return responsiveValue<int>(
      mobile: mobile,
      tablet: tablet,
      laptop: laptop,
      desktop: desktop,
    );
  }
}
