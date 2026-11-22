import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';

/// Section 1: What We Do
/// An editorial introduction to VingnxApps with bold typography and asymmetrical layout.
class WhatWeDoSection extends StatelessWidget {
  const WhatWeDoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final isTablet = context.isTablet;

    return SectionContainer(
      backgroundColor: AppColors.background,
      child: SlideIn(
        direction: SlideDirection.up,
        distance: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isMobile || isTablet)
              _buildMobileTabletLayout(context)
            else
              _buildDesktopLayout(context),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column: Eyebrow + Bold Editorial Headline
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'WHAT WE DO',
                style: AppTypography.eyebrow,
              ),
              AppSpacing.vLg,
              Text(
                'Technology.\nDesign.\nInnovation.',
                style: AppTypography.responsiveDisplay(context).copyWith(
                  height: 1.08,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.5,
                ),
              ),
            ],
          ),
        ),
        AppSpacing.hXxl,
        // Right Column: Statement, Divider, & Focus Areas
        Expanded(
          flex: 6,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppSpacing.vLg,
              Text(
                'We turn ideas into practical digital solutions. From mobile applications and websites to custom software and intelligent AI systems, we help businesses build, improve, and grow through technology.',
                style: AppTypography.bodyLarge.copyWith(
                  fontSize: 20,
                  height: 1.6,
                  color: AppColors.primaryText,
                ),
              ),
              AppSpacing.vXxl,
              Container(
                height: 1,
                color: AppColors.border,
              ),
              AppSpacing.vXl,
              _buildFocusPillarsRow(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileTabletLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'WHAT WE DO',
          style: AppTypography.eyebrow,
        ),
        AppSpacing.vMd,
        Text(
          'Technology. Design. Innovation.',
          style: AppTypography.responsiveDisplay(context).copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -1.0,
          ),
        ),
        AppSpacing.vLg,
        Text(
          'We turn ideas into practical digital solutions. From mobile applications and websites to custom software and intelligent AI systems, we help businesses build, improve, and grow through technology.',
          style: AppTypography.bodyLarge.copyWith(
            color: AppColors.primaryText,
          ),
        ),
        AppSpacing.vXl,
        Container(
          height: 1,
          color: AppColors.border,
        ),
        AppSpacing.vLg,
        _buildFocusPillarsRow(isVertical: true),
      ],
    );
  }

  Widget _buildFocusPillarsRow({bool isVertical = false}) {
    final pillars = [
      _PillarItem(number: '01', label: 'Engineering Excellence'),
      _PillarItem(number: '02', label: 'User-Centric Design'),
      _PillarItem(number: '03', label: 'Scalable Architecture'),
    ];

    if (isVertical) {
      return Column(
        children: pillars
            .map(
              (p) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Text(
                      p.number,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      p.label,
                      style: AppTypography.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: pillars
          .map(
            (p) => Expanded(
              child: Row(
                children: [
                  Text(
                    p.number,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.accent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      p.label,
                      style: AppTypography.bodySmall.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _PillarItem {
  final String number;
  final String label;

  _PillarItem({required this.number, required this.label});
}
