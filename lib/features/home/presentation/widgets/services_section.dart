import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';
import '../../../../shared/widgets/section_heading.dart';

class ServiceItemData {
  final String number;
  final String title;
  final String description;
  final IconData icon;

  const ServiceItemData({
    required this.number,
    required this.title,
    required this.description,
    required this.icon,
  });
}

/// Section 2: Our Services
/// Editorial bordered rows featuring high-impact typography, numbered items, and subtle hover states.
class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  static const List<ServiceItemData> services = [
    ServiceItemData(
      number: '01',
      title: 'Mobile Application Development',
      description: 'Custom Android and iOS applications designed to deliver seamless, intuitive experiences.',
      icon: AppIcons.mobile,
    ),
    ServiceItemData(
      number: '02',
      title: 'Web Development',
      description: 'Responsive websites and web applications built for performance, usability, and scalability.',
      icon: AppIcons.web,
    ),
    ServiceItemData(
      number: '03',
      title: 'Custom Software Solutions',
      description: 'Business-specific software designed to simplify workflows, solve problems, and improve operations.',
      icon: AppIcons.code,
    ),
    ServiceItemData(
      number: '04',
      title: 'AI & Machine Learning',
      description: 'Intelligent applications, AI integrations, automation, and machine-learning-powered solutions.',
      icon: Icons.psychology_outlined,
    ),
    ServiceItemData(
      number: '05',
      title: 'UI/UX & Digital Product Design',
      description: 'Designing digital products with intuitive interfaces, meaningful experiences, and thoughtful interactions.',
      icon: Icons.palette_outlined,
    ),
  ];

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
              eyebrow: 'OUR SERVICES',
              title: 'What We Do Best',
              description: 'We deliver end-to-end digital capabilities designed to transform complex business challenges into intuitive, scalable software.',
            ),
            AppSpacing.vXxl,
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppColors.border, width: 1),
                ),
              ),
              child: Column(
                children: List.generate(services.length, (index) {
                  return _ServiceRowItem(
                    service: services[index],
                    onTap: () => context.go(AppConstants.routeServices),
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

class _ServiceRowItem extends StatefulWidget {
  final ServiceItemData service;
  final VoidCallback onTap;

  const _ServiceRowItem({
    required this.service,
    required this.onTap,
  });

  @override
  State<_ServiceRowItem> createState() => _ServiceRowItemState();
}

class _ServiceRowItemState extends State<_ServiceRowItem> {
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
            vertical: isMobile ? 24 : 32,
            horizontal: _isHovered ? (isMobile ? 12 : 20) : 0,
          ),
          decoration: BoxDecoration(
            color: _isHovered ? AppColors.accentLight.withValues(alpha: 0.5) : Colors.transparent,
            border: const Border(
              bottom: BorderSide(color: AppColors.border, width: 1),
            ),
            borderRadius: BorderRadius.circular(_isHovered ? 6 : 0),
          ),
          child: isMobile ? _buildMobileContent() : _buildDesktopContent(),
        ),
      ),
    );
  }

  Widget _buildDesktopContent() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Service Number
        SizedBox(
          width: 60,
          child: Text(
            widget.service.number,
            style: AppTypography.eyebrow.copyWith(
              fontSize: 16,
              color: _isHovered ? AppColors.accent : AppColors.secondaryText,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        // Service Title
        Expanded(
          flex: 4,
          child: Row(
            children: [
              Icon(
                widget.service.icon,
                size: 24,
                color: _isHovered ? AppColors.accent : AppColors.primaryText,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  widget.service.title,
                  style: AppTypography.h3.copyWith(
                    color: _isHovered ? AppColors.accent : AppColors.primaryText,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 24),
        // Short Description
        Expanded(
          flex: 5,
          child: Text(
            widget.service.description,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.secondaryText,
            ),
          ),
        ),
        // Action Arrow
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.translationValues(_isHovered ? 6 : 0, 0, 0),
          child: Icon(
            AppIcons.arrowRight,
            size: 22,
            color: _isHovered ? AppColors.accent : AppColors.secondaryText.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileContent() {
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
                const SizedBox(width: 12),
                Icon(
                  widget.service.icon,
                  size: 20,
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
          widget.service.title,
          style: AppTypography.h3.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryText,
          ),
        ),
        AppSpacing.vXs,
        Text(
          widget.service.description,
          style: AppTypography.bodySmall.copyWith(
            color: AppColors.secondaryText,
          ),
        ),
      ],
    );
  }
}
