import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.accent,
        primary: AppColors.accent,
        surface: AppColors.surfaceLight,
        onPrimary: AppColors.white,
        onSurface: AppColors.primaryText,
        brightness: Brightness.light,
      ),
      fontFamily: AppTypography.fontFamily,
      textTheme: TextTheme(
        displayLarge: AppTypography.heroHeadline,
        displayMedium: AppTypography.displayHeadline,
        headlineLarge: AppTypography.h1,
        headlineMedium: AppTypography.h2,
        headlineSmall: AppTypography.h3,
        titleLarge: AppTypography.h4,
        bodyLarge: AppTypography.bodyLarge,
        bodyMedium: AppTypography.bodyMedium,
        bodySmall: AppTypography.bodySmall,
        labelLarge: AppTypography.buttonText,
        labelMedium: AppTypography.uppercaseLabel,
        labelSmall: AppTypography.caption,
      ),
      dividerColor: AppColors.border,
      disabledColor: AppColors.disabledText,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBackground,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.accent,
        primary: AppColors.accent,
        surface: AppColors.surfaceDark,
        onPrimary: AppColors.white,
        onSurface: AppColors.lightText,
        brightness: Brightness.dark,
      ),
      fontFamily: AppTypography.fontFamily,
      textTheme: TextTheme(
        displayLarge: AppTypography.heroHeadline.copyWith(color: AppColors.lightText),
        displayMedium: AppTypography.displayHeadline.copyWith(color: AppColors.lightText),
        headlineLarge: AppTypography.h1.copyWith(color: AppColors.lightText),
        headlineMedium: AppTypography.h2.copyWith(color: AppColors.lightText),
        headlineSmall: AppTypography.h3.copyWith(color: AppColors.lightText),
        titleLarge: AppTypography.h4.copyWith(color: AppColors.lightText),
        bodyLarge: AppTypography.bodyLarge.copyWith(color: AppColors.secondaryText),
        bodyMedium: AppTypography.bodyMedium.copyWith(color: AppColors.secondaryText),
        bodySmall: AppTypography.bodySmall.copyWith(color: AppColors.secondaryText),
        labelLarge: AppTypography.buttonText,
        labelMedium: AppTypography.uppercaseLabel.copyWith(color: AppColors.lightText),
        labelSmall: AppTypography.caption.copyWith(color: AppColors.secondaryText),
      ),
      dividerColor: AppColors.borderDark,
      disabledColor: AppColors.disabledText,
    );
  }
}
