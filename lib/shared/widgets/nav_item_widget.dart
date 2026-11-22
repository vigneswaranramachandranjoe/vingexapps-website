import 'package:flutter/material.dart';
import '../../core/animations/app_animations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../models/navigation_item_model.dart';

/// Navigation item widget featuring smooth hover underline animation, active route state,
/// dark header support, and keyboard accessibility.
class NavItemWidget extends StatefulWidget {
  final NavigationItemModel item;
  final bool isActive;
  final VoidCallback onTap;
  final bool isDark;

  const NavItemWidget({
    super.key,
    required this.item,
    required this.isActive,
    required this.onTap,
    this.isDark = false,
  });

  @override
  State<NavItemWidget> createState() => _NavItemWidgetState();
}

class _NavItemWidgetState extends State<NavItemWidget> {
  bool _isHovered = false;
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    final activeTextColor = widget.isDark ? AppColors.white : AppColors.primaryText;
    final inactiveTextColor = widget.isDark ? AppColors.mutedText : AppColors.secondaryText;
    final underlineColor = widget.isDark ? AppColors.accent : AppColors.primaryText;

    final color = (widget.isActive || _isHovered || _isFocused) ? activeTextColor : inactiveTextColor;

    return FocusableActionDetector(
      onShowFocusHighlight: (focused) => setState(() => _isFocused = focused),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.item.icon != null) ...[
                      Icon(widget.item.icon, size: 16, color: color),
                      const SizedBox(width: 6),
                    ],
                    Text(
                      widget.item.title,
                      style: AppTypography.navText.copyWith(
                        color: color,
                        fontWeight: (widget.isActive || _isHovered) ? FontWeight.w600 : FontWeight.w500,
                      ),
                    ),
                    if (widget.item.badge != null) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          widget.item.badge!,
                          style: AppTypography.caption.copyWith(
                            fontSize: 10,
                            color: AppColors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                // Smooth Animated Underline
                AnimatedContainer(
                  duration: AppAnimations.fast,
                  curve: AppAnimations.defaultCurve,
                  height: 2,
                  width: (widget.isActive || _isHovered || _isFocused) ? 20 : 0,
                  color: (widget.isActive || _isHovered || _isFocused) ? underlineColor : AppColors.transparent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
