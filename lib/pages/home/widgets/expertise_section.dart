import 'package:flutter/material.dart';
import '../../../core/animations/animation_widgets.dart';
import '../../../core/animations/app_animations.dart';
import '../../../core/responsive/responsive_helpers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/section_container.dart';
import '../../../shared/widgets/section_heading.dart';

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
/// Showcases VignexApps' technical capabilities cleanly organized by category.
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
                crossAxisSpacing: context.isMobile ? 12 : 20,
                mainAxisSpacing: context.isMobile ? 12 : 20,
                mainAxisExtent: context.isMobile ? 176 : (context.isTablet ? 205 : 220),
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
    final isMobile = context.isMobile;
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: EdgeInsets.all(isMobile ? 18 : 22),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered ? AppColors.accent.withValues(alpha: 0.55) : AppColors.border,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: _isHovered ? 0.09 : 0.035),
              blurRadius: _isHovered ? 22 : 12,
              offset: Offset(0, _isHovered ? 8 : 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.accentLight,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(widget.category.icon, size: 20, color: AppColors.accent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.category.categoryName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.eyebrow.copyWith(
                      color: AppColors.primaryText,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.9,
                    ),
                  ),
                ),
                Icon(Icons.arrow_outward_rounded, size: 17, color: AppColors.mutedText),
              ],
            ),
            const Spacer(),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.category.technologies.map((tech) => _TechChip(name: tech)).toList(),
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
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
        decoration: BoxDecoration(
          color: _chipHovered ? AppColors.accentLight : const Color(0xFFF7F7FA),
          borderRadius: BorderRadius.circular(9),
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
