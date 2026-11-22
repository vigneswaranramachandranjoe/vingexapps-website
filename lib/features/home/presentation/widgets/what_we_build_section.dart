import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';
import '../../../../shared/widgets/section_heading.dart';

class SolutionItem {
  final String title;
  final String tag;
  final IconData icon;

  const SolutionItem({
    required this.title,
    required this.tag,
    required this.icon,
  });
}

/// Section 3: What We Build
/// Explains the specific types of digital products VingnxApps engineers.
/// Features a structured, clean 4-column grid layout distinct from the Services section.
class WhatWeBuildSection extends StatelessWidget {
  const WhatWeBuildSection({super.key});

  static const List<SolutionItem> solutions = [
    SolutionItem(
      title: 'Business Management Applications',
      tag: 'Internal Tools & Operations',
      icon: Icons.business_center_outlined,
    ),
    SolutionItem(
      title: 'E-commerce Platforms',
      tag: 'Digital Commerce & Payments',
      icon: Icons.shopping_bag_outlined,
    ),
    SolutionItem(
      title: 'Booking and Appointment Systems',
      tag: 'Scheduling & Dispatch',
      icon: Icons.calendar_today_outlined,
    ),
    SolutionItem(
      title: 'Enterprise Applications',
      tag: 'Scalable Corporate Systems',
      icon: Icons.corporate_fare_outlined,
    ),
    SolutionItem(
      title: 'Customer Management Systems',
      tag: 'CRM & Client Portals',
      icon: Icons.people_outline,
    ),
    SolutionItem(
      title: 'Workflow Automation',
      tag: 'Process Optimization',
      icon: Icons.auto_mode_outlined,
    ),
    SolutionItem(
      title: 'AI-Powered Applications',
      tag: 'Smart Systems & Insights',
      icon: Icons.auto_awesome_outlined,
    ),
    SolutionItem(
      title: 'Custom Digital Platforms',
      tag: 'Tailored Ecosystems',
      icon: Icons.layers_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final columnCount = context.responsiveColumnCount(
      mobile: 1,
      tablet: 2,
      laptop: 4,
      desktop: 4,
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
              eyebrow: 'WHAT WE BUILD',
              title: 'Solutions built around your business.',
              description: 'Every business has unique challenges. We create tailored digital solutions designed around real requirements, workflows, and goals.',
            ),
            AppSpacing.vXxl,
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: solutions.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columnCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: context.isMobile ? 2.5 : 1.35,
              ),
              itemBuilder: (context, index) {
                return _SolutionCard(
                  item: solutions[index],
                  onTap: () => context.go(AppConstants.routeSolutions),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SolutionCard extends StatefulWidget {
  final SolutionItem item;
  final VoidCallback onTap;

  const _SolutionCard({
    required this.item,
    required this.onTap,
  });

  @override
  State<_SolutionCard> createState() => _SolutionCardState();
}

class _SolutionCardState extends State<_SolutionCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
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
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _isHovered ? AppColors.accent : AppColors.background,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      widget.item.icon,
                      size: 20,
                      color: _isHovered ? AppColors.white : AppColors.primaryText,
                    ),
                  ),
                  Text(
                    'SOLUTIONS',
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
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                  color: AppColors.primaryText,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                widget.item.tag,
                style: AppTypography.caption.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
