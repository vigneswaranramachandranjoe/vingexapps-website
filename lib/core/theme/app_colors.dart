import 'package:flutter/material.dart';

/// Centralized color definitions for the Vignex Apps design system.
/// Uses semantic names to support light and dark sections across the application.
class AppColors {
  // Backgrounds
  static const Color background = Color(0xFFF5F5F3);
  static const Color primaryBackground = Color(0xFFF5F5F3);
  static const Color darkBackground = Color(0xFF111111);
  static const Color dark = Color(0xFF111111);

  // Surfaces
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1A1A1A);
  static const Color surfaceDarkCard = Color(0xFF1E1E1E);

  // Text Colors
  static const Color primaryText = Color(0xFF111111);
  static const Color secondaryText = Color(0xFF696969);
  static const Color lightText = Color(0xFFF5F5F3);
  static const Color darkText = Color(0xFF111111);
  static const Color mutedText = Color(0xFF8E8E93);
  static const Color disabledText = Color(0xFFA0A0A0);

  // Brand Accent
  static const Color accent = Color(0xFF5B5CF6);
  static const Color accentHover = Color(0xFF494AE0);
  static const Color accentLight = Color(0xFFEEF0FF);
  static const Color accentDark = Color(0xFF3B3CC0);

  // Borders & Dividers
  static const Color border = Color(0xFFE3E3E0);
  static const Color borderDark = Color(0xFF262626);

  // Neutrals
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color overlay = Color(0x66000000);
  static const Color transparent = Colors.transparent;

  // State colors
  static const Color disabledBackground = Color(0xFFE8E8E5);
  static const Color disabledBorder = Color(0xFFD1D1CE);
}
