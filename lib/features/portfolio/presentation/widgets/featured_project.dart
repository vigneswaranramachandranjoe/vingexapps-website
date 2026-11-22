import 'package:flutter/material.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../models/project_item_model.dart';

/// Large editorial featured project showcase component.
class FeaturedProjectCard extends StatefulWidget {
  final ProjectItemModel project;
  final VoidCallback onTap;

  const FeaturedProjectCard({
    super.key,
    required this.project,
    required this.onTap,
  });

  @override
  State<FeaturedProjectCard> createState() => _FeaturedProjectCardState();
}

class _FeaturedProjectCardState extends State<FeaturedProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final isTablet = context.isTablet;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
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
                      color: AppColors.black.withValues(alpha: 0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [],
          ),
          child: Padding(
            padding: EdgeInsets.all(isMobile ? 20 : 32),
            child: isMobile || isTablet ? _buildMobileContent() : _buildDesktopContent(),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopContent() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left Column: Metadata & Descriptions
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'FEATURED CASE STUDY',
                      style: AppTypography.caption.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                        fontSize: 10,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    widget.project.year,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.mutedText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              AppSpacing.vLg,
              Text(
                widget.project.title,
                style: AppTypography.displayHeadline.copyWith(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.8,
                  color: AppColors.primaryText,
                ),
              ),
              AppSpacing.vSm,
              Text(
                widget.project.tagline,
                style: AppTypography.bodyLarge.copyWith(
                  fontSize: 18,
                  color: AppColors.primaryText,
                  fontWeight: FontWeight.w500,
                ),
              ),
              AppSpacing.vMd,
              Text(
                widget.project.description,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.secondaryText,
                  height: 1.6,
                ),
              ),
              AppSpacing.vLg,
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: widget.project.technologies.map((tech) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                    child: Text(
                      tech,
                      style: AppTypography.caption.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                  );
                }).toList(),
              ),
              AppSpacing.vXl,
              Row(
                children: [
                  Text(
                    'Explore Case Details',
                    style: AppTypography.buttonText.copyWith(
                      color: _isHovered ? AppColors.accent : AppColors.primaryText,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    transform: Matrix4.translationValues(_isHovered ? 6 : 0, 0, 0),
                    child: Icon(
                      AppIcons.arrowRight,
                      size: 20,
                      color: _isHovered ? AppColors.accent : AppColors.primaryText,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        AppSpacing.hXxl,
        // Right Column: Visual Artwork Graphic Mockup
        Expanded(
          flex: 6,
          child: _ProjectVisualCanvas(
            project: widget.project,
            isHovered: _isHovered,
            height: 320,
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
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'FEATURED',
                style: AppTypography.caption.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 10,
                ),
              ),
            ),
            Text(
              widget.project.year,
              style: AppTypography.caption.copyWith(
                color: AppColors.mutedText,
              ),
            ),
          ],
        ),
        AppSpacing.vLg,
        _ProjectVisualCanvas(
          project: widget.project,
          isHovered: _isHovered,
          height: 200,
        ),
        AppSpacing.vLg,
        Text(
          widget.project.title,
          style: AppTypography.h2.copyWith(
            fontWeight: FontWeight.w800,
            fontSize: 22,
          ),
        ),
        AppSpacing.vXs,
        Text(
          widget.project.tagline,
          style: AppTypography.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryText,
          ),
        ),
        AppSpacing.vSm,
        Text(
          widget.project.description,
          style: AppTypography.bodySmall.copyWith(
            color: AppColors.secondaryText,
          ),
        ),
        AppSpacing.vMd,
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: widget.project.technologies.map((tech) {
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
                  fontSize: 11,
                  color: AppColors.primaryText,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _ProjectVisualCanvas extends StatelessWidget {
  final ProjectItemModel project;
  final bool isHovered;
  final double height;

  const _ProjectVisualCanvas({
    required this.project,
    required this.isHovered,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      height: height,
      decoration: BoxDecoration(
        color: project.themeColor,
        borderRadius: BorderRadius.circular(6),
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
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background grid lines pattern
          CustomPaint(
            painter: _CanvasGridPainter(
              color: AppColors.white.withValues(alpha: 0.08),
            ),
          ),
          // Center Icon & Branding Frame
          Center(
            child: AnimatedScale(
              scale: isHovered ? 1.05 : 1.0,
              duration: const Duration(milliseconds: 200),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.white.withValues(alpha: 0.25),
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  project.categoryIcon,
                  size: height > 250 ? 44 : 32,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
          // Bottom Label Overlay
          Positioned(
            bottom: 16,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  project.category.label.toUpperCase(),
                  style: AppTypography.caption.copyWith(
                    color: AppColors.white.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                    fontSize: 10,
                  ),
                ),
                Icon(
                  AppIcons.arrowUpRight,
                  size: 16,
                  color: AppColors.white.withValues(alpha: 0.8),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CanvasGridPainter extends CustomPainter {
  final Color color;

  _CanvasGridPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.0;

    const step = 28.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _CanvasGridPainter oldDelegate) => false;
}
