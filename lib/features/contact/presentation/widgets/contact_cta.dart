import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/section_container.dart';

/// Contact Page Closing Call-to-Action Section.
class ContactCta extends StatelessWidget {
  final VoidCallback onStartConversation;

  const ContactCta({
    super.key,
    required this.onStartConversation,
  });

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
                'LET\'S TALK',
                style: AppTypography.eyebrow.copyWith(
                  color: AppColors.accent,
                ),
              ),
              AppSpacing.vLg,
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Text(
                  "Have an idea? Let's make it happen.",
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
                  "Tell us about your requirements, challenges, or ideas. We'll explore how technology can help you move forward.",
                  style: AppTypography.bodyLarge.copyWith(
                    color: AppColors.mutedText,
                    height: 1.6,
                  ),
                ),
              ),
              AppSpacing.vXxl,
              PrimaryButton(
                text: 'Start a Conversation',
                trailingIcon: AppIcons.arrowRight,
                size: AppButtonSize.large,
                onPressed: onStartConversation,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
