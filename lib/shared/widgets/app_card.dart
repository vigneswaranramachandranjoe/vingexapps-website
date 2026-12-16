import 'package:flutter/material.dart';
import '../../core/animations/app_animations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

/// Minimal reusable card component adhering to the Vignex Apps editorial visual system.
/// Used selectively for feature grids, service items, or portfolio highlights.
class AppCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? hoverBorderColor;
  final double borderWidth;
  final BorderRadius? borderRadius;
  final bool enableHover;
  final bool isDark;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.borderColor,
    this.hoverBorderColor,
    this.borderWidth = 1.0,
    this.borderRadius,
    this.enableHover = true,
    this.isDark = false,
    this.onTap,
  });

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final effectiveBg = widget.backgroundColor ??
        (widget.isDark ? AppColors.surfaceDarkCard : AppColors.surface);

    final defaultBorder = widget.borderColor ??
        (widget.isDark ? AppColors.borderDark : AppColors.border);

    final hoverBorder = widget.hoverBorderColor ??
        (widget.isDark ? AppColors.lightText : AppColors.primaryText);

    final effectiveBorderColor = (_isHovered && widget.enableHover) ? hoverBorder : defaultBorder;
    final effectiveRadius = widget.borderRadius ?? BorderRadius.circular(4.0);

    Widget cardContent = AnimatedContainer(
      duration: AppAnimations.fast,
      curve: AppAnimations.defaultCurve,
      padding: widget.padding ?? const EdgeInsets.all(AppSpacing.lg),
      margin: widget.margin,
      decoration: BoxDecoration(
        color: effectiveBg,
        borderRadius: effectiveRadius,
        border: Border.all(
          color: effectiveBorderColor,
          width: widget.borderWidth,
        ),
        boxShadow: (_isHovered && widget.enableHover)
            ? [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: widget.isDark ? 0.3 : 0.05),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: widget.child,
    );

    if (widget.onTap != null || widget.enableHover) {
      cardContent = MouseRegion(
        cursor: widget.onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onEnter: (_) {
          if (widget.enableHover) setState(() => _isHovered = true);
        },
        onExit: (_) {
          if (widget.enableHover) setState(() => _isHovered = false);
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: AppAnimations.fast,
            curve: AppAnimations.defaultCurve,
            transform: Matrix4.translationValues(
              0,
              (_isHovered && widget.enableHover) ? -3.0 : 0.0,
              0,
            ),
            child: cardContent,
          ),
        ),
      );
    }

    return cardContent;
  }
}
