import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/page_container.dart';

/// Portfolio Page Hero Section.
class PortfolioHero extends StatelessWidget {
  const PortfolioHero({super.key});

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
                'OUR WORK',
                style: AppTypography.eyebrow,
              ),
              AppSpacing.vLg,
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Text(
                  'Ideas transformed into digital experiences.',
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
                  'We build digital products, applications, and software solutions that turn ideas into meaningful experiences.',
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
