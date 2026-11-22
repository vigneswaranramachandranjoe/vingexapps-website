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

/// Our Expertise Section on the About Page.
class AboutExpertiseSection extends StatelessWidget {
  const AboutExpertiseSection({super.key});

  @override
  Widget build(BuildContext context) {
    final columnCount = context.responsiveColumnCount(
      mobile: 1,
      tablet: 2,
      laptop: 3,
      desktop: 3,
    );

    return SectionContainer(
      backgroundColor: AppColors.background,
      child: SlideIn(
        direction: SlideDirection.up,
        distance: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeading(
              eyebrow: 'OUR EXPERTISE',
              title: 'Core Technical Capabilities',
              description: 'We bring end-to-end software engineering capabilities across web, mobile, custom software, and intelligent AI integrations.',
            ),
            AppSpacing.vXxl,
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: AboutData.expertise.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columnCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: context.isMobile ? 2.2 : 1.4,
              ),
              itemBuilder: (context, index) {
                return _ExpertiseCard(item: AboutData.expertise[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpertiseCard extends StatefulWidget {
  final ExpertiseItemData item;

  const _ExpertiseCard({required this.item});

  @override
  State<_ExpertiseCard> createState() => _ExpertiseCardState();
}

class _ExpertiseCardState extends State<_ExpertiseCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  widget.item.icon,
                  size: 22,
                  color: _isHovered ? AppColors.accent : AppColors.primaryText,
                ),
                Text(
                  'EXPERTISE',
                  style: AppTypography.caption.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                    color: AppColors.mutedText,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              widget.item.title,
              style: AppTypography.h4.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryText,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.item.tag,
              style: AppTypography.caption.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
