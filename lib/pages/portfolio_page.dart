import 'package:flutter/material.dart';
import '../core/animations/animation_widgets.dart';
import '../core/animations/app_animations.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../shared/layouts/main_layout.dart';
import '../shared/widgets/section_container.dart';
import './portfolio/data/projects_data.dart';
import './portfolio/models/project_item_model.dart';
import './portfolio/widgets/featured_project.dart';
import './portfolio/widgets/portfolio_cta.dart';
import './portfolio/widgets/portfolio_filter.dart';
import './portfolio/widgets/portfolio_hero.dart';
import './portfolio/widgets/project_detail_modal.dart';
import './portfolio/widgets/project_item.dart';

/// Complete, premium Portfolio / Our Work Page for VignexApps.
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  ProjectCategory _selectedCategory = ProjectCategory.all;

  @override
  Widget build(BuildContext context) {
    // Filter projects
    final filteredProjects = _selectedCategory == ProjectCategory.all
        ? ProjectsData.projects
        : ProjectsData.projects.where((p) => p.category == _selectedCategory).toList();

    // Featured project
    final featuredProject = filteredProjects.firstWhere(
      (p) => p.isFeatured,
      orElse: () => filteredProjects.isNotEmpty ? filteredProjects.first : ProjectsData.projects.first,
    );

    // Grid projects (remaining)
    final gridProjects = filteredProjects.where((p) => p.id != featuredProject.id).toList();

    return MainLayout(
      transparentHeader: false,
      child: Column(
        children: [
          const PortfolioHero(),
          SectionContainer(
            backgroundColor: AppColors.surface,
            child: SlideIn(
              direction: SlideDirection.up,
              distance: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filter Bar
                  PortfolioFilter(
                    selectedCategory: _selectedCategory,
                    onCategoryChanged: (cat) {
                      setState(() => _selectedCategory = cat);
                    },
                  ),
                  AppSpacing.vXxl,

                  // Featured Showcase Banner
                  if (filteredProjects.isNotEmpty)
                    FeaturedProjectCard(
                      project: featuredProject,
                      onTap: () => ProjectDetailModal.show(context, featuredProject),
                    ),

                  if (gridProjects.isNotEmpty) ...[
                    AppSpacing.vXxl,
                    // Remaining Projects Grid
                    ProjectGrid(
                      projects: gridProjects,
                      onProjectSelected: (project) {
                        ProjectDetailModal.show(context, project);
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
          const PortfolioCta(),
        ],
      ),
    );
  }
}
