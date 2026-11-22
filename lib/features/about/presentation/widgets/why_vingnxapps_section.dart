import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';
import '../../../../shared/widgets/section_heading.dart';
import '../../data/about_data.dart';

/// Why VingnxApps Section outlining our approach to software development.
class WhyVingnxappsSection extends StatelessWidget {
  const WhyVingnxappsSection({super.key});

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
              eyebrow: 'WHY VINGNXAPPS',
              title: 'Our Engineering Approach',
              description: 'How we ensure digital projects are built thoughtfully, transparently, and with long-term reliability.',
            ),
            AppSpacing.vXxl,
            if (isMobile || isTablet)
              _buildMobileTabletPillars()
            else
              _buildDesktopPillars(),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopPillars() {
    const pillars = AboutData.whyChooseUs;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(pillars.length, (index) {
        final item = pillars[index];
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: index == pillars.length - 1 ? 0 : 20),
            padding: const EdgeInsets.only(top: 18),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.border, width: 2),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.number,
                  style: AppTypography.displayHeadline.copyWith(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: AppColors.accent,
                  ),
                ),
                AppSpacing.vMd,
                Text(
                  item.title,
                  style: AppTypography.h4.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryText,
                  ),
                ),
                AppSpacing.vSm,
                Text(
                  item.description,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.secondaryText,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildMobileTabletPillars() {
    const pillars = AboutData.whyChooseUs;

    return Column(
      children: List.generate(pillars.length, (index) {
        final item = pillars[index];
        final isLast = index == pillars.length - 1;

        return Container(
          padding: const EdgeInsets.only(bottom: 24),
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
                  width: 48,
                  child: Text(
                    item.number,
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
                        item.title,
                        style: AppTypography.h3.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryText,
                        ),
                      ),
                      AppSpacing.vXs,
                      Text(
                        item.description,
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
