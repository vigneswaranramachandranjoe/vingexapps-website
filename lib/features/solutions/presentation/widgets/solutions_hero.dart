import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/page_container.dart';

/// Solutions Page Hero Section.
class SolutionsHero extends StatelessWidget {
  const SolutionsHero({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Container(
      width: double.infinity,
      color: AppColors.background,
      padding: EdgeInsets.only(
        top: isMobile ? AppSpacing.sectionSmall : AppSpacing.section,
        bottom: isMobile ? AppSpacing.sectionSmall : AppSpacing.section,
      ),
      child: PageContainer(
        maxWidth: AppSpacing.maxContentWidth,
        child: SlideIn(
          direction: SlideDirection.up,
          distance: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'OUR SOLUTIONS',
                style: AppTypography.eyebrow,
              ),
              AppSpacing.vLg,
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Text(
                  'Digital solutions for real-world challenges.',
                  style: AppTypography.responsiveHero(context).copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1.5,
                  ),
                ),
              ),
              AppSpacing.vLg,
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Text(
                  'We build tailored digital products and technology solutions that help businesses simplify operations, improve experiences, and unlock new opportunities.',
                  style: AppTypography.bodyLarge.copyWith(
                    fontSize: isMobile ? 16 : 20,
                    height: 1.6,
                    color: AppColors.primaryText,
                  ),
                ),
              ),
              AppSpacing.vXxl,
              Container(
                height: 1,
                width: double.infinity,
                color: AppColors.border,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
