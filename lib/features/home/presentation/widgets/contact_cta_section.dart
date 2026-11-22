import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/section_container.dart';

/// Section 6: Contact CTA Section
/// High-contrast dark closing banner driving visitors to initiate contact.
class ContactCtaSection extends StatelessWidget {
  const ContactCtaSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return SectionContainer(
      backgroundColor: AppColors.darkBackground,
      verticalPadding: isMobile ? AppSpacing.section : AppSpacing.sectionLarge,
      child: SlideIn(
        direction: SlideDirection.up,
        distance: 24,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: RadialGradient(
              center: Alignment.topRight,
              radius: 1.5,
              colors: [
                AppColors.accent.withValues(alpha: 0.15),
                Colors.transparent,
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'GET IN TOUCH',
                style: AppTypography.eyebrow.copyWith(
                  color: AppColors.accent,
                ),
              ),
              AppSpacing.vLg,
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Text(
                  "Have an idea? Let's build it.",
                  style: AppTypography.responsiveDisplay(context).copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1.2,
                  ),
                ),
              ),
              AppSpacing.vMd,
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Text(
                  "Whether you need a website, mobile application, custom software, or an AI-powered solution, let's discuss how technology can help your business.",
                  style: AppTypography.bodyLarge.copyWith(
                    color: AppColors.mutedText,
                    height: 1.6,
                  ),
                ),
              ),
              AppSpacing.vXxl,
              PrimaryButton(
                text: 'Start a Project',
                trailingIcon: AppIcons.arrowRight,
                size: AppButtonSize.large,
                onPressed: () => context.go(AppConstants.routeContact),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
