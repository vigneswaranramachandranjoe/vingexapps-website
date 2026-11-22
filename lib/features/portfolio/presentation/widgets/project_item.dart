import 'package:flutter/material.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../models/project_item_model.dart';

/// Editorial project grid item card.
class ProjectItemCard extends StatefulWidget {
  final ProjectItemModel project;
  final VoidCallback onTap;

  const ProjectItemCard({
    super.key,
    required this.project,
    required this.onTap,
  });

  @override
  State<ProjectItemCard> createState() => _ProjectItemCardState();
}

class _ProjectItemCardState extends State<ProjectItemCard> {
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
              // Top Image Visual Banner
              _ProjectCardGraphic(
                project: widget.project,
                isHovered: _isHovered,
              ),
              AppSpacing.vMd,
              // Metadata
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.project.category.label.toUpperCase(),
                    style: AppTypography.eyebrow.copyWith(
                      fontSize: 10,
                      color: AppColors.accent,
                    ),
                  ),
                  Text(
                    widget.project.year,
                    style: AppTypography.caption.copyWith(
                      fontSize: 11,
                      color: AppColors.mutedText,
                    ),
                  ),
                ],
              ),
              AppSpacing.vSm,
              // Title
              Text(
                widget.project.title,
                style: AppTypography.h3.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryText,
                ),
              ),
              AppSpacing.vXs,
              // Tagline
              Text(
                widget.project.tagline,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.secondaryText,
                  height: 1.4,
                ),
              ),
              AppSpacing.vMd,
              // Technologies
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: widget.project.technologies.take(3).map((tech) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                    child: Text(
                      tech,
                      style: AppTypography.caption.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primaryText,
                      ),
                    ),
                  );
                }).toList(),
              ),
              AppSpacing.vSm,
              Row(
                children: [
                  Text(
                    'View Case',
                    style: AppTypography.caption.copyWith(
                      color: _isHovered ? AppColors.accent : AppColors.primaryText,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 6),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    transform: Matrix4.translationValues(_isHovered ? 4 : 0, 0, 0),
                    child: Icon(
                      AppIcons.arrowRight,
                      size: 14,
                      color: _isHovered ? AppColors.accent : AppColors.primaryText,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectCardGraphic extends StatelessWidget {
  final ProjectItemModel project;
  final bool isHovered;

  const _ProjectCardGraphic({
    required this.project,
    required this.isHovered,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        color: project.themeColor,
        borderRadius: BorderRadius.circular(4),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            project.themeColor,
            project.themeColor.withValues(alpha: 0.8),
            AppColors.darkBackground,
          ],
        ),
      ),
      child: Center(
        child: AnimatedScale(
          scale: isHovered ? 1.08 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: Icon(
            project.categoryIcon,
            size: 32,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}

/// Project Grid Layout component supporting responsive column grid.
class ProjectGrid extends StatelessWidget {
  final List<ProjectItemModel> projects;
  final ValueChanged<ProjectItemModel> onProjectSelected;

  const ProjectGrid({
    super.key,
    required this.projects,
    required this.onProjectSelected,
  });

  @override
  Widget build(BuildContext context) {
    final columnCount = context.responsiveColumnCount(
      mobile: 1,
      tablet: 2,
      laptop: 3,
      desktop: 3,
    );

    if (projects.isEmpty) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 48),
        alignment: Alignment.center,
        child: Text(
          'No projects found in this category.',
          style: AppTypography.bodyLarge.copyWith(
            color: AppColors.secondaryText,
          ),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: projects.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columnCount,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: context.isMobile ? 0.85 : 0.78,
      ),
      itemBuilder: (context, index) {
        final project = projects[index];
        return ProjectItemCard(
          project: project,
          onTap: () => onProjectSelected(project),
        );
      },
    );
  }
}
