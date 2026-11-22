import 'package:flutter/material.dart';
import '../../core/animations/app_animations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

enum AppButtonSize {
  small(height: 38, horizontalPadding: 16, fontSize: 13, iconSize: 16),
  medium(height: 48, horizontalPadding: 24, fontSize: 15, iconSize: 18),
  large(height: 56, horizontalPadding: 32, fontSize: 16, iconSize: 20);

  final double height;
  final double horizontalPadding;
  final double fontSize;
  final double iconSize;

  const AppButtonSize({
    required this.height,
    required this.horizontalPadding,
    required this.fontSize,
    required this.iconSize,
  });
}

/// Reusable Primary Button with solid accent styling, hover animation, loading state,
/// disabled state, and keyboard focus accessibility.
class PrimaryButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final AppButtonSize size;
  final bool isLoading;
  final bool isDisabled;
  final bool fullWidth;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.trailingIcon,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.fullWidth = false,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  bool _isHovered = false;
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    final bool effectiveDisabled = widget.isDisabled || widget.onPressed == null || widget.isLoading;

    Color bgColor;
    if (effectiveDisabled) {
      bgColor = AppColors.disabledBackground;
    } else if (_isHovered || _isFocused) {
      bgColor = AppColors.accentHover;
    } else {
      bgColor = AppColors.accent;
    }

    final textColor = effectiveDisabled ? AppColors.disabledText : AppColors.white;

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
              boxShadow: (_isHovered && !effectiveDisabled)
                  ? [
                      BoxShadow(
                        color: AppColors.accent.withValues(alpha: 0.25),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: content,
          ),
        ),
      ),
    );
  }
}
