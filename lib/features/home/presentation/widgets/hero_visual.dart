import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/app_card.dart';

/// Original Flutter-native tech visual composition representing digital architecture,
/// mobile & web engineering, cloud infrastructure, and AI integration.
class HeroVisual extends StatefulWidget {
  const HeroVisual({super.key});

  @override
  State<HeroVisual> createState() => _HeroVisualState();
}

class _HeroVisualState extends State<HeroVisual> with SingleTickerProviderStateMixin {
  late AnimationController _floatController;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(begin: 0.0, end: -10.0).animate(
      CurvedAnimation(
        parent: _floatController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeIn(
      delay: const Duration(milliseconds: 400),
      duration: const Duration(milliseconds: 700),
      child: AnimatedBuilder(
        animation: _floatAnimation,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(0, _floatAnimation.value),
            child: HoverScale(
              scale: 1.015,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Primary Editorial Dark Card Fragment
                  AppCard(
                    isDark: true,
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    backgroundColor: AppColors.darkBackground,
                    borderColor: AppColors.borderDark,
                    borderRadius: BorderRadius.circular(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Card Header Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                _statusDot(AppColors.accent),
                                const SizedBox(width: 8),
                                _statusDot(AppColors.white.withValues(alpha: 0.4)),
                                const SizedBox(width: 8),
                                _statusDot(AppColors.white.withValues(alpha: 0.2)),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceDark,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.borderDark),
                              ),
                              child: Text(
                                'v2.4 SYSTEM ACTIVE',
                                style: AppTypography.caption.copyWith(
                                  color: AppColors.mutedText,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        AppSpacing.vLg,
                        // Code Fragment Header
                        Row(
                          children: [
                            const Icon(AppIcons.code, color: AppColors.accent, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              'VingnxCore.Architecture',
                              style: AppTypography.h4.copyWith(
                                color: AppColors.white,
                                fontFamily: AppTypography.fontFamily,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        AppSpacing.vMd,
                        // Code & System Spec Lines
                        _codeLine('class EnterpriseSolution implements ScalableApp {'),
                        _codeLine('  final double reliability = 99.99;'),
                        _codeLine('  final List<String> techStack = ['),
                        _codeLine('    "Flutter Web & Mobile",'),
                        _codeLine('    "Cloud Microservices",'),
                        _codeLine('    "AI Model Integration",'),
                        _codeLine('  ];'),
                        _codeLine('}'),
                        AppSpacing.vLg,
                        // Bottom Architecture Metrics Bar
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceDark,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.borderDark),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _metricItem('Latency', '< 20ms'),
                              _verticalDivider(),
                              _metricItem('Availability', '99.99%'),
                              _verticalDivider(),
                              _metricItem('Security', 'AES-256'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Floating Top Right Accent Badge Card
                  Positioned(
                    top: -24,
                    right: -20,
                    child: FadeIn(
                      delay: const Duration(milliseconds: 600),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border, width: 1.5),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.black.withValues(alpha: 0.08),
                              blurRadius: 16,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.accentLight,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Icon(AppIcons.cloud, color: AppColors.accent, size: 18),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Cloud Native',
                                  style: AppTypography.buttonText.copyWith(
                                    fontSize: 13,
                                    color: AppColors.primaryText,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  'Serverless Architecture',
                                  style: AppTypography.caption.copyWith(
                                    fontSize: 11,
                                    color: AppColors.secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Floating Bottom Left AI Badge Card
                  Positioned(
                    bottom: -20,
                    left: -20,
                    child: FadeIn(
                      delay: const Duration(milliseconds: 750),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.accent.withValues(alpha: 0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(AppIcons.speed, color: AppColors.white, size: 20),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'AI & Intelligence',
                                  style: AppTypography.buttonText.copyWith(
                                    fontSize: 13,
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  'Next-Gen Performance',
                                  style: AppTypography.caption.copyWith(
                                    fontSize: 11,
                                    color: AppColors.white.withValues(alpha: 0.8),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _statusDot(Color color) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _codeLine(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        text,
        style: AppTypography.bodySmall.copyWith(
          color: AppColors.mutedText,
          fontFamily: 'monospace',
          fontSize: 13,
          height: 1.4,
        ),
      ),
    );
  }

  Widget _metricItem(String label, String value) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: AppTypography.buttonText.copyWith(
            color: AppColors.white,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: AppTypography.caption.copyWith(
            color: AppColors.mutedText,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(
      width: 1,
      height: 24,
      color: AppColors.borderDark,
    );
  }
}
