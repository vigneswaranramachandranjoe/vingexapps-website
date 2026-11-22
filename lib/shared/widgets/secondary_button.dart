import 'package:flutter/material.dart';
import '../../core/animations/app_animations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import 'primary_button.dart' show AppButtonSize;

/// Reusable Secondary Button with minimal border/text design, smooth hover transition,
/// loading state, dark theme compatibility, and keyboard accessibility.
class SecondaryButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final AppButtonSize size;
  final bool isLoading;
  final bool isDisabled;
  final bool isDark;
  final bool fullWidth;

  const SecondaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.trailingIcon,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.isDark = false,
    this.fullWidth = false,
  });

  @override
  State<SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<SecondaryButton> {
  bool _isHovered = false;
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    final bool effectiveDisabled = widget.isDisabled || widget.onPressed == null || widget.isLoading;

    final baseBorderColor = widget.isDark ? AppColors.borderDark : AppColors.border;
    final baseTextColor = widget.isDark ? AppColors.lightText : AppColors.primaryText;

    Color borderColor;
    Color bgColor;
    Color textColor;

    if (effectiveDisabled) {
      borderColor = AppColors.disabledBorder;
      bgColor = AppColors.transparent;
      textColor = AppColors.disabledText;
    } else if (_isHovered || _isFocused) {
      borderColor = AppColors.primaryText;
      bgColor = widget.isDark ? AppColors.white.withValues(alpha: 0.08) : AppColors.primaryText;
      textColor = widget.isDark ? AppColors.white : AppColors.white;
    } else {
      borderColor = baseBorderColor;
      bgColor = AppColors.transparent;
      textColor = baseTextColor;
    }

    Widget content = Row(
      mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.isLoading) ...[
          SizedBox(
            width: widget.size.iconSize,
            height: widget.size.iconSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(textColor),
            ),
          ),
          const SizedBox(width: 10),
        ] else if (widget.icon != null) ...[
          Icon(widget.icon, size: widget.size.iconSize, color: textColor),
          const SizedBox(width: 8),
        ],
        Text(
          widget.text,
          style: AppTypography.buttonText.copyWith(
            fontSize: widget.size.fontSize,
            color: textColor,
          ),
        ),
        if (widget.trailingIcon != null && !widget.isLoading) ...[
          const SizedBox(width: 8),
          Icon(widget.trailingIcon, size: widget.size.iconSize, color: textColor),
        ],
      ],
    );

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
            curve: AppAnimations.defaultCurve,
            height: widget.size.height,
            padding: EdgeInsets.symmetric(horizontal: widget.size.horizontalPadding),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: borderColor, width: 1.5),
            ),
            child: content,
          ),
        ),
      ),
    );
  }
}
