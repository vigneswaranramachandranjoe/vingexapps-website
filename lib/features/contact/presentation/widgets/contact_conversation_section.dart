import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';

/// Conversation Philosophy Section on the Contact Page.
class ContactConversationSection extends StatelessWidget {
  const ContactConversationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      backgroundColor: AppColors.background,
      child: SlideIn(
        direction: SlideDirection.up,
        distance: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PHILOSOPHY',
              style: AppTypography.eyebrow.copyWith(
                color: AppColors.accent,
              ),
            ),
            AppSpacing.vLg,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 850),
              child: Text(
                'The right technology starts with the right conversation.',
                style: AppTypography.responsiveH1(context).copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.8,
                ),
              ),
            ),
            AppSpacing.vMd,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Text(
                "We believe every great digital product starts with understanding the problem. Let's discuss your ideas, goals, and possibilities.",
                style: AppTypography.bodyLarge.copyWith(
                  color: AppColors.secondaryText,
                  height: 1.6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
