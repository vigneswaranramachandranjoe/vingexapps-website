import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';
import '../../../../shared/widgets/section_heading.dart';
import '../../data/services_data.dart';

/// Capabilities Section displaying VingnxApps' technical capabilities cleanly categorized.
class CapabilitiesSection extends StatelessWidget {
  const CapabilitiesSection({super.key});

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
              eyebrow: 'TECHNICAL CAPABILITIES',
              title: 'Technologies & Tools',
              description: 'Modern, reliable technologies that power our digital products and enterprise solutions.',
            ),
            AppSpacing.vXxl,
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: ServicesData.capabilityGroups.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columnCount,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: context.isMobile ? 1.6 : 1.45,
              ),
              itemBuilder: (context, index) {
                return _CapabilityGroupCard(group: ServicesData.capabilityGroups[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _CapabilityGroupCard extends StatefulWidget {
  final TechCapabilityGroup group;

  const _CapabilityGroupCard({required this.group});

  @override
  State<_CapabilityGroupCard> createState() => _CapabilityGroupCardState();
}

class _CapabilityGroupCardState extends State<_CapabilityGroupCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(24),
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
          children: [
            Row(
              children: [
                Icon(
                  widget.group.icon,
                  size: 20,
                  color: AppColors.accent,
                ),
                const SizedBox(width: 10),
                Text(
                  widget.group.category,
                  style: AppTypography.eyebrow.copyWith(
                    color: AppColors.primaryText,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            AppSpacing.vLg,
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.group.technologies.map((tech) {
                return _TechChip(name: tech);
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _TechChip extends StatefulWidget {
  final String name;

  const _TechChip({required this.name});

  @override
  State<_TechChip> createState() => _TechChipState();
}

class _TechChipState extends State<_TechChip> {
  bool _chipHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _chipHovered = true),
      onExit: (_) => setState(() => _chipHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: _chipHovered ? AppColors.accentLight : AppColors.background,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: _chipHovered ? AppColors.accent : AppColors.border,
            width: 1,
          ),
        ),
        child: Text(
          widget.name,
          style: AppTypography.bodySmall.copyWith(
            fontWeight: FontWeight.w600,
            color: _chipHovered ? AppColors.accentDark : AppColors.primaryText,
          ),
        ),
      ),
    );
  }
}
