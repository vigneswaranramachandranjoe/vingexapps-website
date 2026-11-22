import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

/// Minimal, elegant 1px section divider adhering to the editorial design aesthetic.
class SectionDivider extends StatelessWidget {
  final Color? color;
  final double height;
  final double thickness;
  final double? verticalMargin;
  final double? maxWidth;
  final bool isDark;

  const SectionDivider({
    super.key,
    this.color,
    this.height = 1.0,
    this.thickness = 1.0,
    this.verticalMargin,
    this.maxWidth = AppSpacing.maxContentWidth,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final dividerColor = color ?? (isDark ? AppColors.borderDark : AppColors.border);

    final divider = Divider(
      height: height,
      thickness: thickness,
      color: dividerColor,
    );

    Widget content = maxWidth != null
        ? Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth!),
              child: divider,
            ),
          )
        : divider;

    if (verticalMargin != null && verticalMargin! > 0) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: verticalMargin!),
        child: content,
      );
    }

    return content;
  }
}
