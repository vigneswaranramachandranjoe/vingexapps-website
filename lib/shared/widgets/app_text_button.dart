import 'package:flutter/material.dart';
import '../../core/animations/app_animations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

/// Reusable Text Button with minimal text-based styling, smooth hover arrow translation,
/// dark section compatibility, and focus accessibility.
class AppTextButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final bool isDark;
  final bool isDisabled;
  final bool isLoading;

  const AppTextButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.trailingIcon,
    this.isDark = false,
    this.isDisabled = false,
    this.isLoading = false,
  });

  @override
  State<AppTextButton> createState() => _AppTextButtonState();
}

class _AppTextButtonState extends State<AppTextButton> {
  bool _isHovered = false;
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    final bool effectiveDisabled = widget.isDisabled || widget.onPressed == null || widget.isLoading;

    final Color defaultColor = widget.isDark ? AppColors.lightText : AppColors.primaryText;
    const Color hoverColor = AppColors.accent;

    Color color;
    if (effectiveDisabled) {
      color = AppColors.disabledText;
    } else if (_isHovered || _isFocused) {
      color = hoverColor;
    } else {
      color = defaultColor;
    }

    return FocusableActionDetector(
      onShowFocusHighlight: (focused) => setState(() => _isFocused = focused),
      child: MouseRegion(
        cursor: effectiveDisabled ? SystemMouseCursors.basic : SystemMouseCursors.click,
        onEnter: (_) {
          if (!effectiveDisabled) setState(() => _isHovered = true);
        },
        onExit: (_) {
          if (!effectiveDisabled) setState(() => _isHovered = false);
        },
        child: GestureDetector(
          onTap: effectiveDisabled ? null : widget.onPressed,
          child: AnimatedContainer(
            duration: AppAnimations.fast,
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.isLoading) ...[
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(color),
                    ),
                  ),
                  const SizedBox(width: 8),
                ] else if (widget.icon != null) ...[
                  Icon(widget.icon, size: 16, color: color),
                  const SizedBox(width: 6),
                ],
                Text(
                  widget.text,
                  style: AppTypography.buttonText.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (widget.trailingIcon != null && !widget.isLoading) ...[
                  const SizedBox(width: 6),
                  AnimatedTranslate(
                    offset: _isHovered ? const Offset(4, 0) : Offset.zero,
                    duration: AppAnimations.fast,
                    child: Icon(widget.trailingIcon, size: 16, color: color),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Simple translate animation helper widget for sliding trailing icon on hover.
class AnimatedTranslate extends StatelessWidget {
  final Offset offset;
  final Duration duration;
  final Widget child;

  const AnimatedTranslate({
    super.key,
    required this.offset,
    required this.duration,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: duration,
      curve: AppAnimations.defaultCurve,
      transform: Matrix4.translationValues(offset.dx, offset.dy, 0),
      child: child,
    );
  }
}
