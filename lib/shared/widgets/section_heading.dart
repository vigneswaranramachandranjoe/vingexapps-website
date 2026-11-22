import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';

/// Editorial section heading widget supporting eyebrow label, title, body description,
/// alignment options, dark theme styling, and responsive typography scaling.
class SectionHeading extends StatelessWidget {
  final String? eyebrow;
  final String title;
  final String? description;
  final CrossAxisAlignment crossAxisAlignment;
  final TextAlign textAlign;
  final bool isDark;
  final double? maxDescriptionWidth;

  const SectionHeading({
    super.key,
    this.eyebrow,
    required this.title,
    this.description,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.textAlign = TextAlign.left,
    this.isDark = false,
    this.maxDescriptionWidth = 640.0,
  });

  @override
  Widget build(BuildContext context) {
    final titleColor = isDark ? AppColors.lightText : AppColors.primaryText;
    final bodyColor = isDark ? AppColors.mutedText : AppColors.secondaryText;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: crossAxisAlignment,
      children: [
        if (eyebrow != null && eyebrow!.isNotEmpty) ...[
          Text(
            eyebrow!.toUpperCase(),
            textAlign: textAlign,
            style: AppTypography.eyebrow,
          ),
          AppSpacing.vSm,
        ],
        Text(
          title,
          textAlign: textAlign,
          style: AppTypography.responsiveH1(context).copyWith(color: titleColor),
        ),
        if (description != null && description!.isNotEmpty) ...[
          AppSpacing.vMd,
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxDescriptionWidth ?? double.infinity),
            child: Text(
              description!,
              textAlign: textAlign,
              style: AppTypography.bodyLarge.copyWith(color: bodyColor),
            ),
          ),
        ],
      ],
    );
  }
}
