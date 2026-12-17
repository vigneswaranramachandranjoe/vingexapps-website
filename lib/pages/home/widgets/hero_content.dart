
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/animations/animation_widgets.dart';
import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/responsive/responsive_helpers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';

/// Responsive Hero Content for Vignex Apps.
/// Left-center aligned with dark typography for the light background.
class HeroContent extends StatelessWidget {
  const HeroContent({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final isTablet = context.isTablet;

    // Responsive typography
    double headlineSize = 64;
    double letterSpacing = -2.2;

    if (isMobile) {
      headlineSize = 34;
      letterSpacing = -1.0;
    } else if (isTablet) {
      headlineSize = 46;
      letterSpacing = -1.5;
    }

    final headlineStyle = AppTypography.heroHeadline.copyWith(
      fontSize: headlineSize,
      height: 1.1,
      fontWeight: FontWeight.w800,
      letterSpacing: letterSpacing,
      color: const Color(0xFF101B3D),
    );

    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 0, // PageContainer already adds the side space
          vertical: isMobile ? 30 : 40,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isMobile ? 550 : 750,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Headline
              SlideIn(
                delay: const Duration(milliseconds: 100),
                direction: SlideDirection.up,
                distance: 25,
                child: Text(
                  "Building digital experiences.\nCreating what's next.",
                  style: headlineStyle,
                  textAlign: TextAlign.left,
                ),
              ),

              AppSpacing.vXl,

              // Description
              SlideIn(
                delay: const Duration(milliseconds: 250),
                direction: SlideDirection.up,
                distance: 20,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 620,
                  ),
                  child: Text(
                    'We design and develop mobile applications, websites, '
                    'software solutions, and AI-powered experiences that '
                    'help businesses move forward.',
                    textAlign: TextAlign.left,
                    style: AppTypography.bodyLarge.copyWith(
                      color: const Color(0xFF475569),
                      height: 1.6,
                      fontSize: isMobile ? 16 : 18,
                    ),
                  ),
                ),
              ),

              AppSpacing.vXxl,

              // Primary CTA
              SlideIn(
                delay: const Duration(milliseconds: 400),
                direction: SlideDirection.up,
                distance: 15,
                child: _HeroPrimaryCtaButton(
                  onPressed: () {
                    context.go(AppConstants.routeContact);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Responsive primary CTA button.
class _HeroPrimaryCtaButton extends StatefulWidget {
  final VoidCallback onPressed;

  const _HeroPrimaryCtaButton({
    required this.onPressed,
  });

  @override
  State<_HeroPrimaryCtaButton> createState() =>
      _HeroPrimaryCtaButtonState();
}

class _HeroPrimaryCtaButtonState
    extends State<_HeroPrimaryCtaButton> {
  bool _isHovered = false;
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return FocusableActionDetector(
      onShowFocusHighlight: (focused) {
        setState(() => _isFocused = focused);
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          setState(() => _isHovered = true);
        },
        onExit: (_) {
          setState(() => _isHovered = false);
        },
        child: GestureDetector(
          onTap: widget.onPressed,
          child: AnimatedContainer(
            duration: AppAnimations.fast,
            curve: AppAnimations.defaultCurve,
            height: 54,
            padding: const EdgeInsets.symmetric(
              horizontal: 32,
            ),
            decoration: BoxDecoration(
              color: _isHovered || _isFocused
                  ? AppColors.accentLight
                  : AppColors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: const Color(0xFFE2E8F0),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withValues(
                    alpha: _isHovered ? 0.18 : 0.10,
                  ),
                  blurRadius: _isHovered ? 20 : 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Start a Project',
                  style: AppTypography.buttonText.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF101B3D),
                  ),
                ),

                const SizedBox(width: 12),

                AnimatedContainer(
                  duration: AppAnimations.fast,
                  curve: AppAnimations.defaultCurve,
                  transform: Matrix4.translationValues(
                    _isHovered ? 4.0 : 0.0,
                    0,
                    0,
                  ),
                  child: const Icon(
                    AppIcons.arrowRight,
                    size: 20,
                    color: Color(0xFF101B3D),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
