import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

enum AppIconSize {
  small(16.0),
  medium(24.0),
  large(32.0),
  xlarge(48.0);

  final double value;
  const AppIconSize(this.value);
}

/// Reusable icon component adhering to the Vignex Apps design system.
class AppIcon extends StatelessWidget {
  final IconData icon;
  final AppIconSize size;
  final double? customSize;
  final Color? color;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;

  const AppIcon({
    super.key,
    required this.icon,
    this.size = AppIconSize.medium,
    this.customSize,
    this.color,
    this.backgroundColor,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final double iconSize = customSize ?? size.value;
    final Color iconColor = color ?? AppColors.primaryText;

    final iconWidget = Icon(
      icon,
      size: iconSize,
      color: iconColor,
    );

    if (backgroundColor == null) {
      return iconWidget;
    }

    return Container(
      padding: padding ?? EdgeInsets.all(iconSize * 0.4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: borderRadius ?? BorderRadius.circular(8),
      ),
      child: iconWidget,
    );
  }
}
