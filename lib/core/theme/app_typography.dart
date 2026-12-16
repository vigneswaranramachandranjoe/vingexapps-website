import 'package:flutter/material.dart';
import '../responsive/responsive_breakpoints.dart';
import 'app_colors.dart';

/// Centralized editorial typography system for Vignex Apps design system.
/// Standardized font hierarchy, heights, weights, and responsive scaling.
class AppTypography {
  static const String fontFamily = 'Manrope';

  /// Hero Heading: Ultra large editorial title for homepage hero (56px)
  static TextStyle heroHeadline = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 56,
    height: 1.12,
    fontWeight: FontWeight.w700,
    letterSpacing: -1.68,
    color: AppColors.primaryText,
  );

  /// Display Heading: Prominent page/hero title (44px)
  static TextStyle displayHeadline = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 44,
    height: 1.16,
    fontWeight: FontWeight.w700,
    letterSpacing: -1.1,
    color: AppColors.primaryText,
  );

  /// H1: Primary section heading (36px)
  static TextStyle h1 = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 36,
    height: 1.22,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.72,
    color: AppColors.primaryText,
  );

  /// H2: Sub-section heading (28px)
  static TextStyle h2 = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    height: 1.28,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.42,
    color: AppColors.primaryText,
  );

  /// H3: Group title / feature title (22px)
  static TextStyle h3 = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 22,
    height: 1.35,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.22,
    color: AppColors.primaryText,
  );

  /// H4: Card title / minor heading (18px)
  static TextStyle h4 = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    height: 1.4,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryText,
  );

  /// Body Large: Featured body paragraph (18px)
  static TextStyle bodyLarge = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    height: 1.6,
    fontWeight: FontWeight.w400,
    color: AppColors.secondaryText,
  );

  /// Body Medium / BodyText: Standard paragraph body text (16px)
  static TextStyle bodyMedium = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 1.6,
    fontWeight: FontWeight.w400,
    color: AppColors.secondaryText,
  );

  /// Alias for backward compatibility
  static TextStyle bodyText = bodyMedium;

  /// Body Small: Compact body text (14px)
  static TextStyle bodySmall = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w400,
    color: AppColors.secondaryText,
  );

  /// Caption: Footer info, meta, metadata (12px)
  static TextStyle caption = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 1.4,
    fontWeight: FontWeight.w400,
    color: AppColors.secondaryText,
  );

  /// Eyebrow: Uppercase section tags / category indicators (12px)
  static TextStyle eyebrow = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 1.33,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.44,
    color: AppColors.accent,
  );

  /// Uppercase Label alias
  static TextStyle uppercaseLabel = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 1.33,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.96,
    color: AppColors.primaryText,
  );

  /// Button Text: Primary and secondary button label (15px)
  static TextStyle buttonText = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    height: 1.33,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.15,
    color: AppColors.white,
  );

  /// Navigation Text: Header nav items (14px)
  static TextStyle navText = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 1.4,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryText,
  );

  /// Aliases for backward compatibility
  static TextStyle cardTitle = h4;
  static TextStyle sectionHeadline = h1;

  // Responsive typography helpers
  static TextStyle responsiveHero(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < ResponsiveBreakpoints.tablet) {
      return heroHeadline.copyWith(fontSize: 34, height: 1.18, letterSpacing: -1.0);
    } else if (width < ResponsiveBreakpoints.laptop) {
      return heroHeadline.copyWith(fontSize: 44, height: 1.15, letterSpacing: -1.3);
    }
    return heroHeadline;
  }

  static TextStyle responsiveDisplay(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < ResponsiveBreakpoints.tablet) {
      return displayHeadline.copyWith(fontSize: 28, height: 1.2, letterSpacing: -0.7);
    } else if (width < ResponsiveBreakpoints.laptop) {
      return displayHeadline.copyWith(fontSize: 36, height: 1.18, letterSpacing: -0.9);
    }
    return displayHeadline;
  }

  static TextStyle responsiveH1(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < ResponsiveBreakpoints.tablet) {
      return h1.copyWith(fontSize: 24, height: 1.25, letterSpacing: -0.5);
    } else if (width < ResponsiveBreakpoints.laptop) {
      return h1.copyWith(fontSize: 30, height: 1.22, letterSpacing: -0.6);
    }
    return h1;
  }

  static TextStyle responsiveH2(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < ResponsiveBreakpoints.tablet) {
      return h2.copyWith(fontSize: 20, height: 1.3, letterSpacing: -0.3);
    }
    return h2;
  }
}
