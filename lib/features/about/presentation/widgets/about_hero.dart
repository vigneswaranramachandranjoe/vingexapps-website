import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/page_container.dart';

/// About Page Hero Section.
class AboutHero extends StatelessWidget {
  const AboutHero({super.key});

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
                'ABOUT VINGNXAPPS',
                style: AppTypography.eyebrow,
              ),
              AppSpacing.vLg,
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 920),
                child: Text(
                  'We believe technology should move ideas forward.',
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
                  'At VingnxApps, we transform ideas into meaningful digital experiences through technology, design, and innovation.',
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
