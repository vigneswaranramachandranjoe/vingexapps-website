import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';
import '../../../../shared/widgets/section_heading.dart';

class TechCategoryItem {
  final String categoryName;
  final IconData icon;
  final List<String> technologies;

  const TechCategoryItem({
    required this.categoryName,
    required this.icon,
    required this.technologies,
  });
}

/// Section 5: Technology & Expertise
/// Showcases VingnxApps' technical capabilities cleanly organized by category.
class ExpertiseSection extends StatelessWidget {
  const ExpertiseSection({super.key});

  static const List<TechCategoryItem> categories = [
    TechCategoryItem(
      categoryName: 'MOBILE',
      icon: Icons.smartphone_outlined,
      technologies: ['Flutter', 'Dart'],
    ),
    TechCategoryItem(
      categoryName: 'WEB',
      icon: Icons.language_outlined,
      technologies: ['HTML', 'CSS', 'JavaScript', 'TypeScript'],
    ),
    TechCategoryItem(
      categoryName: 'BACKEND',
      icon: Icons.dns_outlined,
      technologies: ['Python', 'FastAPI', 'Django', 'Node.js'],
    ),
    TechCategoryItem(
      categoryName: 'AI & MACHINE LEARNING',
      icon: Icons.psychology_outlined,
      technologies: ['Artificial Intelligence', 'Machine Learning', 'AI Integration'],
    ),
    TechCategoryItem(
      categoryName: 'DATABASE & CLOUD',
      icon: Icons.storage_outlined,
      technologies: ['Firebase', 'SQL', 'NoSQL'],
    ),
  ];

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
              eyebrow: 'TECHNOLOGY & EXPERTISE',
              title: 'Proven tech stack. Reliable architecture.',
              description: 'We build with modern, battle-tested technologies and frameworks to ensure performance, security, and long-term maintainability.',
            ),
            AppSpacing.vXxl,
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columnCount,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: context.isMobile ? 1.6 : 1.4,
              ),
              itemBuilder: (context, index) {
                return _TechCategoryCard(category: categories[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _TechCategoryCard extends StatefulWidget {
  final TechCategoryItem category;

  const _TechCategoryCard({required this.category});

  @override
  State<_TechCategoryCard> createState() => _TechCategoryCardState();
}

class _TechCategoryCardState extends State<_TechCategoryCard> {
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
                  widget.category.icon,
                  size: 20,
                  color: AppColors.accent,
                ),
                const SizedBox(width: 10),
                Text(
                  widget.category.categoryName,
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
              children: widget.category.technologies.map((tech) {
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
