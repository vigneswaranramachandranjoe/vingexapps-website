import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';
import '../../../../shared/widgets/section_heading.dart';
import '../../data/solutions_data.dart';

/// Solutions Overview Section presenting the 8 core solution categories.
class SolutionsOverview extends StatelessWidget {
  const SolutionsOverview({super.key});

  @override
  Widget build(BuildContext context) {
    final columnCount = context.responsiveColumnCount(
      mobile: 1,
      tablet: 1,
      laptop: 2,
      desktop: 2,
    );

    return SectionContainer(
      backgroundColor: AppColors.surface,
      child: SlideIn(
        direction: SlideDirection.up,
        distance: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeading(
              eyebrow: 'SOLUTION CATEGORIES',
              title: 'Built around your business needs.',
              description: 'Every business has different challenges. We develop solutions designed around your goals, workflows, and requirements.',
            ),
            AppSpacing.vXxl,
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: SolutionsData.solutionCategories.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columnCount,
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                childAspectRatio: context.isMobile ? 1.05 : 1.35,
              ),
              itemBuilder: (context, index) {
                return _SolutionCategoryCard(category: SolutionsData.solutionCategories[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SolutionCategoryCard extends StatefulWidget {
  final SolutionCategoryData category;

  const _SolutionCategoryCard({required this.category});

  @override
  State<_SolutionCategoryCard> createState() => _SolutionCategoryCardState();
}

class _SolutionCategoryCardState extends State<_SolutionCategoryCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: _isHovered ? AppColors.accent : AppColors.border,
            width: 1,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppColors.black.withValues(alpha: 0.04),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Top Header: Number & Icon
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      widget.category.number,
                      style: AppTypography.eyebrow.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Icon(
                      widget.category.icon,
                      size: 22,
                      color: _isHovered ? AppColors.accent : AppColors.primaryText,
                    ),
                  ],
                ),
                Text(
                  'SOLUTION',
                  style: AppTypography.caption.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                    color: AppColors.mutedText,
                  ),
                ),
              ],
            ),
            AppSpacing.vLg,
            // Title
            Text(
              widget.category.title,
              style: AppTypography.h3.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryText,
              ),
            ),
            AppSpacing.vSm,
            // Description
            Text(
              widget.category.description,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.secondaryText,
                height: 1.5,
              ),
            ),
            AppSpacing.vLg,
            // Examples List
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: widget.category.examples.map((example) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _isHovered ? AppColors.accentLight : AppColors.surface,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: _isHovered ? AppColors.accent.withValues(alpha: 0.3) : AppColors.border,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    example,
                    style: AppTypography.caption.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: _isHovered ? AppColors.accentDark : AppColors.secondaryText,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
