import 'package:flutter/material.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/page_container.dart';
import 'hero_content.dart';

/// Cinematic VGV-inspired Homepage Hero Section.
/// Features full-bleed background image (`assets/home_bg.png`), deep navy overlay (`#071B66`),
/// spacious left-aligned headline typography, and a single white primary CTA button.
class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = context.screenHeight;
    // Calculate minimum height for full-viewport impact (capped at a comfortable range)
    final minHeroHeight = screenHeight > 700 ? screenHeight : 700.0;

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: minHeroHeight),
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          // 1. Hero Background Image (Full Bleed, BoxFit.cover)
          Positioned.fill(
            child: Image.asset(
              'assets/home_bg.png',
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (context, error, stackTrace) {
                // Graceful fallback if asset loading encounters platform issue
                return Container(color: const Color(0xFF071B66));
              },
            ),
          ),

          // 2. Cinematic Deep Navy Overlay (#071B66 Gradient)
          Positioned.fill(
            child: Opacity(
              opacity: 0.6,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFA071B66), // Deep navy high opacity on top-left for crisp text contrast
                      Color(0xD905134A), // Rich cinematic blue on bottom-right
                    ],
                  ),
                ),
              ),

            )
          ),

          // 3. Subtle Editorial Radial Light Accent
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topLeft,
                  radius: 1.2,
                  colors: [
                    AppColors.accent.withValues(alpha: 0.18),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // 4. Main Hero Content Layout
          Padding(
            padding: const EdgeInsets.only(top: 108, bottom: AppSpacing.sectionLarge),
            child: PageContainer(
              maxWidth: AppSpacing.maxContentWidth,
              alignment: Alignment.centerLeft,
              child: const HeroContent(),
            ),
          ),
        ],
      ),
    );
  }
}
