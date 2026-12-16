import 'package:flutter/material.dart';
import 'package:vignexappsite/shared/widgets/grid_background.dart';
import '../../../core/responsive/responsive_helpers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/page_container.dart';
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
          // Positioned.fill(
          //   child: Image.asset(
          //     'assets/home_bg2.jpg',
          //     fit: BoxFit.cover,
          //     alignment: Alignment.center,
          //     errorBuilder: (context, error, stackTrace) {
          //       // Graceful fallback if asset loading encounters platform issue
          //       return Container(color: const Color(0xFF071B66));
          //     },
          //   ),
          // ),
GridBackground(
  child: ConstrainedBox(
    constraints: BoxConstraints(
      minWidth: double.infinity,
      minHeight: MediaQuery.sizeOf(context).height,
    ),
    // child: const Center(
    //   child: Text('Your content here'),
    // ),
  ),
),
          // 2. Cinematic Deep Navy Overlay (#071B66 Gradient)
   Positioned.fill(
  child: IgnorePointer(
    child: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0x40FFFFFF),
            Color(0x20DDE7FF),
            Color(0x30A5B4FC),
          ],
        ),
      ),
    ),
  ),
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
              maxWidth: 1440, // same as AppHeader, so the text lines up with the logo
              alignment: Alignment.center,
              child: const HeroContent(),
            ),
          ),
        ],
      ),
    );
  }
}
