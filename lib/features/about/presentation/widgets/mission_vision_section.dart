import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';
import '../../data/about_data.dart';

/// Mission & Vision Section featuring 2 high-contrast cards.
class MissionVisionSection extends StatelessWidget {
  const MissionVisionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return SectionContainer(
      backgroundColor: AppColors.background,
      child: SlideIn(
        direction: SlideDirection.up,
        distance: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isMobile)
              Column(
                children: [
                  _MissionVisionCard(
                    eyebrow: 'OUR MISSION',
                    title: 'Our Mission',
                    content: AboutData.missionText,
                    icon: Icons.flag_outlined,
                  ),
                  AppSpacing.vLg,
                  _MissionVisionCard(
                    eyebrow: 'OUR VISION',
                    title: 'Our Vision',
                    content: AboutData.visionText,
                    icon: Icons.visibility_outlined,
                  ),
                ],
              )
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _MissionVisionCard(
                      eyebrow: 'OUR MISSION',
                      title: 'Our Mission',
                      content: AboutData.missionText,
                      icon: Icons.flag_outlined,
                    ),
                  ),
                  AppSpacing.hXl,
                  Expanded(
                    child: _MissionVisionCard(
                      eyebrow: 'OUR VISION',
                      title: 'Our Vision',
                      content: AboutData.visionText,
                      icon: Icons.visibility_outlined,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _MissionVisionCard extends StatefulWidget {
  final String eyebrow;
  final String title;
  final String content;
  final IconData icon;

  const _MissionVisionCard({
    required this.eyebrow,
    required this.title,
    required this.content,
    required this.icon,
  });

  @override
  State<_MissionVisionCard> createState() => _MissionVisionCardState();
}

class _MissionVisionCardState extends State<_MissionVisionCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(8),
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
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.eyebrow,
                  style: AppTypography.eyebrow.copyWith(
                    color: AppColors.accent,
                  ),
                ),
                Icon(
                  widget.icon,
                  size: 22,
                  color: _isHovered ? AppColors.accent : AppColors.secondaryText,
                ),
              ],
            ),
            AppSpacing.vLg,
            Text(
              widget.title,
              style: AppTypography.h2.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryText,
              ),
            ),
            AppSpacing.vMd,
            Text(
              widget.content,
              style: AppTypography.bodyLarge.copyWith(
                color: AppColors.secondaryText,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
