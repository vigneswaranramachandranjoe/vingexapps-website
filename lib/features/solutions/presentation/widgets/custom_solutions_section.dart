import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';
import '../../data/solutions_data.dart';

/// Custom Solutions Section emphasizing bespoke digital engineering capabilities.
class CustomSolutionsSection extends StatelessWidget {
  const CustomSolutionsSection({super.key});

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
            // Top Section Header
            Text(
              'BESPOKE ENGINEERING',
              style: AppTypography.eyebrow.copyWith(
                color: AppColors.accent,
              ),
            ),
            AppSpacing.vLg,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 850),
              child: Text(
                'Your business is unique. Your solution should be too.',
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
                'Not every challenge can be solved with off-the-shelf software. We work with you to understand your processes and build tailored digital solutions that fit your specific requirements.',
                style: AppTypography.bodyLarge.copyWith(
                  color: AppColors.secondaryText,
                  height: 1.6,
                ),
              ),
            ),
            AppSpacing.vXxl,

            // Pillars Layout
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
    final pillars = SolutionsData.customPillars;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(pillars.length, (index) {
        final item = pillars[index];
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: index == pillars.length - 1 ? 0 : 20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(6),
              border: const Border.fromBorderSide(
                BorderSide(color: AppColors.border, width: 1),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  item.icon,
                  size: 24,
                  color: AppColors.accent,
                ),
                AppSpacing.vLg,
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
    final pillars = SolutionsData.customPillars;

    return Column(
      children: List.generate(pillars.length, (index) {
        final item = pillars[index];
        final isLast = index == pillars.length - 1;

        return Container(
          margin: EdgeInsets.only(bottom: isLast ? 0 : 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(6),
            border: const Border.fromBorderSide(
              BorderSide(color: AppColors.border, width: 1),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                item.icon,
                size: 22,
                color: AppColors.accent,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: AppTypography.h4.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryText,
                      ),
                    ),
                    AppSpacing.vXs,
                    Text(
                      item.description,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
