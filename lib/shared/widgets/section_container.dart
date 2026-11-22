import 'package:flutter/material.dart';
import '../../core/responsive/responsive_helpers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import 'page_container.dart';

/// Reusable section wrapper component for controlling width, background, vertical spacing, and responsive padding.
class SectionContainer extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final double? verticalPadding;
  final double maxWidth;
  final bool isDark;
  final Border? border;

  const SectionContainer({
    super.key,
    required this.child,
    this.backgroundColor,
    this.verticalPadding,
    this.maxWidth = AppSpacing.maxContentWidth,
    this.isDark = false,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBg = backgroundColor ?? (isDark ? AppColors.darkBackground : AppColors.background);
    final effectiveVerticalPadding = verticalPadding ?? context.responsiveSectionPadding;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: effectiveBg,
        border: border,
      ),
      padding: EdgeInsets.symmetric(vertical: effectiveVerticalPadding),
      child: PageContainer(
        maxWidth: maxWidth,
        child: child,
      ),
    );
  }
}
