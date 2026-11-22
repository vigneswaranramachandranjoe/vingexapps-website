import 'package:flutter/material.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../models/project_item_model.dart';

/// Modal Dialog View presenting comprehensive project details and technical breakdown.
class ProjectDetailModal extends StatelessWidget {
  final ProjectItemModel project;

  const ProjectDetailModal({
    super.key,
    required this.project,
  });

  static Future<void> show(BuildContext context, ProjectItemModel project) {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (context) => ProjectDetailModal(project: project),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 48,
        vertical: isMobile ? 24 : 48,
      ),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 860),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border, width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.2),
              blurRadius: 32,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top Header Banner Graphic
                _buildHeaderCanvas(context),

                // Main Content Body
                Padding(
                  padding: EdgeInsets.all(isMobile ? 20 : 36),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title & Tagline
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  project.title,
                                  style: AppTypography.responsiveH1(context).copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primaryText,
                                  ),
                                ),
                                AppSpacing.vXs,
                                Text(
                                  project.tagline,
                                  style: AppTypography.bodyLarge.copyWith(
                                    color: AppColors.secondaryText,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(AppIcons.close, size: 24),
                            color: AppColors.secondaryText,
                            onPressed: () => Navigator.of(context).pop(),
                            tooltip: 'Close',
                          ),
                        ],
                      ),
                      AppSpacing.vLg,
                      const Divider(color: AppColors.border, height: 1),
                      AppSpacing.vLg,

                      // Overview Paragraph
                      Text(
                        'OVERVIEW',
                        style: AppTypography.eyebrow.copyWith(
                          fontSize: 11,
                          color: AppColors.primaryText,
                        ),
                      ),
                      AppSpacing.vSm,
                      Text(
                        project.description,
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.primaryText,
                          height: 1.6,
                        ),
                      ),
                      AppSpacing.vXl,

                      // Challenge & Solution Split
                      if (isMobile) ...[
                        _buildSectionBlock('THE CHALLENGE', project.challenge),
                        AppSpacing.vLg,
                        _buildSectionBlock('THE SOLUTION', project.solution),
                      ] else ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _buildSectionBlock('THE CHALLENGE', project.challenge),
                            ),
                            AppSpacing.hXl,
                            Expanded(
                              child: _buildSectionBlock('THE SOLUTION', project.solution),
                            ),
                          ],
                        ),
                      ],
                      AppSpacing.vXl,

                      // Key Features List
                      Text(
                        'KEY FEATURES',
                        style: AppTypography.eyebrow.copyWith(
                          fontSize: 11,
                          color: AppColors.primaryText,
                        ),
                      ),
                      AppSpacing.vMd,
                      ...project.features.map((feature) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.check_circle_outline,
                                size: 16,
                                color: AppColors.accent,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  feature,
                                  style: AppTypography.bodySmall.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.primaryText,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                      AppSpacing.vXl,

                      // Tech Stack Chips
                      Text(
                        'TECHNOLOGIES USED',
                        style: AppTypography.eyebrow.copyWith(
                          fontSize: 11,
                          color: AppColors.primaryText,
                        ),
                      ),
                      AppSpacing.vMd,
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: project.technologies.map((tech) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.accentLight,
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: AppColors.accent.withValues(alpha: 0.3),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              tech,
                              style: AppTypography.caption.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.accentDark,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      AppSpacing.vXxl,

                      // Bottom Action Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          PrimaryButton(
                            text: 'Close Case View',
                            size: AppButtonSize.medium,
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCanvas(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        color: project.themeColor,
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
      padding: const EdgeInsets.all(24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  project.categoryIcon,
                  size: 28,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                project.category.label.toUpperCase(),
                style: AppTypography.eyebrow.copyWith(
                  color: AppColors.white,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          Text(
            'YEAR ${project.year}',
            style: AppTypography.caption.copyWith(
              color: AppColors.white.withValues(alpha: 0.8),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionBlock(String label, String content) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.eyebrow.copyWith(
              fontSize: 10,
              color: AppColors.accent,
            ),
          ),
          AppSpacing.vXs,
          Text(
            content,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.primaryText,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
