import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';
import '../../../../shared/widgets/section_heading.dart';
import '../../data/services_data.dart';

/// Services Overview Section featuring numbered list items, asymmetrical columns,
/// and smooth hover interactions.
class ServicesOverview extends StatelessWidget {
  final ValueChanged<String>? onServiceSelected;

  const ServicesOverview({
    super.key,
    this.onServiceSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      backgroundColor: AppColors.surface,
      child: SlideIn(
        direction: SlideDirection.up,
        distance: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeading(
              eyebrow: 'OVERVIEW',
              title: 'Core Technical Capabilities',
              description: 'An overview of our six core digital service offerings.',
            ),
            AppSpacing.vXxl,
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppColors.border, width: 1),
                ),
              ),
              child: Column(
                children: List.generate(ServicesData.detailedServices.length, (index) {
                  final service = ServicesData.detailedServices[index];
                  return _OverviewRow(
                    service: service,
                    onTap: () {
                      if (onServiceSelected != null) {
                        onServiceSelected!(service.id);
                      }
                    },
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OverviewRow extends StatefulWidget {
  final DetailedServiceData service;
  final VoidCallback onTap;

  const _OverviewRow({
    required this.service,
    required this.onTap,
  });

  @override
  State<_OverviewRow> createState() => _OverviewRowState();
}

class _OverviewRowState extends State<_OverviewRow> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: EdgeInsets.symmetric(
            vertical: isMobile ? 20 : 28,
            horizontal: _isHovered ? (isMobile ? 12 : 16) : 0,
          ),
          decoration: BoxDecoration(
            color: _isHovered ? AppColors.accentLight.withValues(alpha: 0.4) : Colors.transparent,
            border: const Border(
              bottom: BorderSide(color: AppColors.border, width: 1),
            ),
            borderRadius: BorderRadius.circular(_isHovered ? 4 : 0),
          ),
          child: isMobile ? _buildMobileRow() : _buildDesktopRow(),
        ),
      ),
    );
  }

  Widget _buildDesktopRow() {
    return Row(
      children: [
        SizedBox(
          width: 50,
          child: Text(
            widget.service.number,
            style: AppTypography.eyebrow.copyWith(
              fontSize: 16,
              color: _isHovered ? AppColors.accent : AppColors.secondaryText,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Expanded(
          flex: 4,
          child: Row(
            children: [
              Icon(
                widget.service.icon,
                size: 22,
                color: _isHovered ? AppColors.accent : AppColors.primaryText,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  widget.service.categoryName,
                  style: AppTypography.h3.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: _isHovered ? AppColors.accent : AppColors.primaryText,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          flex: 5,
          child: Text(
            widget.service.title,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.secondaryText,
            ),
          ),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.translationValues(_isHovered ? 6 : 0, 0, 0),
          child: Icon(
            AppIcons.arrowRight,
            size: 20,
            color: _isHovered ? AppColors.accent : AppColors.secondaryText.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(
                  widget.service.number,
                  style: AppTypography.eyebrow.copyWith(
                    fontSize: 14,
                    color: AppColors.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 10),
                Icon(
                  widget.service.icon,
                  size: 18,
                  color: AppColors.primaryText,
                ),
              ],
            ),
            Icon(
              AppIcons.arrowRight,
              size: 18,
              color: _isHovered ? AppColors.accent : AppColors.secondaryText,
            ),
          ],
        ),
        AppSpacing.vSm,
        Text(
          widget.service.categoryName,
          style: AppTypography.h3.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryText,
          ),
        ),
        AppSpacing.vXs,
        Text(
          widget.service.title,
          style: AppTypography.bodySmall.copyWith(
            color: AppColors.secondaryText,
          ),
        ),
      ],
    );
  }
}
