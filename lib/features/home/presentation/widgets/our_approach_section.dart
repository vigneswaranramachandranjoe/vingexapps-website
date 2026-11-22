import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';
import '../../../../shared/widgets/section_heading.dart';

class ProcessStepItem {
  final String number;
  final String title;
  final String description;

  const ProcessStepItem({
    required this.number,
    required this.title,
    required this.description,
  });
}

/// Section 4: Our Approach
/// Clean 4-step process flow with large numbers and strong typography.
class OurApproachSection extends StatelessWidget {
  const OurApproachSection({super.key});

  static const List<ProcessStepItem> steps = [
    ProcessStepItem(
      number: '01',
      title: 'Discover',
      description: 'Understand your business, challenges, requirements, and goals.',
    ),
    ProcessStepItem(
      number: '02',
      title: 'Design',
      description: 'Plan the experience, architecture, and solution around your needs.',
    ),
    ProcessStepItem(
      number: '03',
      title: 'Develop',
      description: 'Build, test, and refine reliable digital solutions.',
    ),
    ProcessStepItem(
      number: '04',
      title: 'Deliver',
      description: 'Launch your solution and continue improving it as your business evolves.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final isTablet = context.isTablet;

    return SectionContainer(
      backgroundColor: AppColors.surface,
      child: SlideIn(
        direction: SlideDirection.up,
        distance: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeading(
              eyebrow: 'OUR APPROACH',
              title: 'A thoughtful process. Meaningful results.',
              description: 'We follow a structured engineering workflow to ensure software projects are delivered efficiently, predictably, and with high standards of quality.',
            ),
            AppSpacing.vXxl,
            if (isMobile || isTablet)
              _buildMobileTabletSteps()
            else
              _buildDesktopSteps(),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopSteps() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: index == steps.length - 1 ? 0 : 24),
            padding: const EdgeInsets.only(top: 20),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.border, width: 2),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.number,
                  style: AppTypography.displayHeadline.copyWith(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    color: AppColors.accent,
                  ),
                ),
                AppSpacing.vMd,
                Text(
                  step.title,
                  style: AppTypography.h3.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryText,
                  ),
                ),
                AppSpacing.vSm,
                Text(
                  step.description,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildMobileTabletSteps() {
    return Column(
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        final isLast = index == steps.length - 1;

        return Container(
          padding: const EdgeInsets.only(bottom: 32),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isLast ? Colors.transparent : AppColors.border,
                width: 1,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 50,
                  child: Text(
                    step.number,
                    style: AppTypography.h2.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.accent,
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step.title,
                        style: AppTypography.h3.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryText,
                        ),
                      ),
                      AppSpacing.vXs,
                      Text(
                        step.description,
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
