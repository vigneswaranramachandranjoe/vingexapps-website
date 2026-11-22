import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/page_container.dart';

/// Contact Page Hero Section.
class ContactHero extends StatelessWidget {
  const ContactHero({super.key});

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
                'START A CONVERSATION',
                style: AppTypography.eyebrow,
              ),
              AppSpacing.vLg,
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Text(
                  "Let's build something meaningful.",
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
                  "Have an idea, a project, or a challenge to solve? We'd love to hear about it. Tell us what you're looking to build, and let's explore how technology can bring your vision to life.",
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
