import 'package:flutter/material.dart';
import '../../../core/animations/animation_widgets.dart';
import '../../../core/animations/app_animations.dart';
import '../../../core/responsive/responsive_helpers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/section_container.dart';

/// Editorial Company Introduction Section.
class CompanyIntroduction extends StatelessWidget {
  const CompanyIntroduction({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final isTablet = context.isTablet;

    return SectionContainer(
      backgroundColor: AppColors.surface,
      child: SlideIn(
        direction: SlideDirection.up,
        distance: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isMobile || isTablet)
              _buildMobileContent(context)
            else
              _buildDesktopContent(context),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopContent(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column: Heading & Narrative
        Expanded(
          flex: 6,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'OUR PURPOSE',
                style: AppTypography.eyebrow.copyWith(
                  color: AppColors.accent,
                ),
              ),
              AppSpacing.vLg,
              Text(
                'Turning ideas into digital solutions.',
                style: AppTypography.responsiveDisplay(context).copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.2,
                ),
              ),
              AppSpacing.vLg,
              Text(
                'Vignex Apps is a technology company focused on building digital products and software solutions that help businesses solve real-world challenges.',
                style: AppTypography.bodyLarge.copyWith(
                  fontSize: 18,
                  height: 1.6,
                  color: AppColors.primaryText,
                ),
              ),
              AppSpacing.vMd,
              Text(
                'We combine engineering, creativity, and thoughtful design to create applications, websites, platforms, and intelligent solutions tailored to business needs.',
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.secondaryText,
                  height: 1.6,
                ),
              ),
              AppSpacing.vMd,
              Text(
                'Our focus is on creating technology that is practical, scalable, reliable, and easy to use.',
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.secondaryText,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
        // AppSpacing.hXxl,
        // // Right Column: Visual Artwork Canvas
        // Expanded(
        //   flex: 5,
        //   child: Container(
        //     height: 380,
        //     decoration: BoxDecoration(
        //       color: AppColors.darkBackground,
        //       borderRadius: BorderRadius.circular(8),
        //       gradient: RadialGradient(
        //         center: Alignment.topRight,
        //         radius: 1.4,
        //         colors: [
        //           AppColors.accent.withValues(alpha: 0.2),
        //           AppColors.darkBackground,
        //         ],
        //       ),
        //       border: Border.all(color: AppColors.borderDark, width: 1),
        //     ),
        //     padding: const EdgeInsets.all(32),
        //     child: Column(
        //       crossAxisAlignment: CrossAxisAlignment.start,
        //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //       children: [
        //         Row(
        //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //           children: [
        //             Text(
        //               'VIGNEX APPS ARCHITECTURE',
        //               style: AppTypography.eyebrow.copyWith(
        //                 color: AppColors.accent,
        //                 fontSize: 10,
        //                 letterSpacing: 1.2,
        //               ),
        //             ),
        //             const Icon(
        //               Icons.code,
        //               size: 20,
        //               color: AppColors.white,
        //             ),
        //           ],
        //         ),
        //         Column(
        //           crossAxisAlignment: CrossAxisAlignment.start,
        //           children: [
        //             Text(
        //               'Technology. Design. Innovation.',
        //               style: AppTypography.h2.copyWith(
        //                 color: AppColors.white,
        //                 fontWeight: FontWeight.w700,
        //               ),
        //             ),
        //             AppSpacing.vSm,
        //             Text(
        //               'Engineering digital solutions built around efficiency, reliability, and human-centered user experience.',
        //               style: AppTypography.bodySmall.copyWith(
        //                 color: AppColors.mutedText,
        //                 height: 1.5,
        //               ),
        //             ),
        //           ],
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
     
      ],
    );
  }

  Widget _buildMobileContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'OUR PURPOSE',
          style: AppTypography.eyebrow.copyWith(
            color: AppColors.accent,
          ),
        ),
        AppSpacing.vMd,
        Text(
          'Turning ideas into digital solutions.',
          style: AppTypography.responsiveDisplay(context).copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        AppSpacing.vLg,
        Text(
          'Vignex Apps is a technology company focused on building digital products and software solutions that help businesses solve real-world challenges.',
          style: AppTypography.bodyLarge.copyWith(
            color: AppColors.primaryText,
          ),
        ),
        AppSpacing.vMd,
        Text(
          'We combine engineering, creativity, and thoughtful design to create applications, websites, platforms, and intelligent solutions tailored to business needs.',
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.secondaryText,
          ),
        ),
        AppSpacing.vMd,
        Text(
          'Our focus is on creating technology that is practical, scalable, reliable, and easy to use.',
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.secondaryText,
          ),
        ),
      ],
    );
  }
}
