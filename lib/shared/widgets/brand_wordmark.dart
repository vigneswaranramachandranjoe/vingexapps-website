import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

/// Minimal, editorial brand wordmark for Vignex Apps with an accent dot indicator.
class BrandWordmark extends StatelessWidget {
  final bool isDark;
  final double fontSize;

  const BrandWordmark({
    super.key,
    this.isDark = false,
    this.fontSize = 20,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? AppColors.lightText : AppColors.primaryText;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(
            color: AppColors.accent,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        RichText(
          text: TextSpan(
            style: AppTypography.h4.copyWith(
              fontSize: fontSize,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.6,
              color: textColor,
            ),
            children: const [
              TextSpan(text: 'Vignex'),
              TextSpan(
                text: 'Apps',
                style: TextStyle(fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
