import 'package:flutter/material.dart';
import '../../core/theme/app_spacing.dart';

/// Reusable page container widget that centers content and enforces maximum content width
/// with responsive horizontal padding across mobile, tablet, desktop, and large displays.
class PageContainer extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;
  final AlignmentGeometry alignment;
  final CrossAxisAlignment crossAxisAlignment;

  const PageContainer({
    super.key,
    required this.child,
    this.maxWidth = AppSpacing.maxContentWidth,
    this.padding,
    this.alignment = Alignment.topCenter,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final effectivePadding = padding ?? AppSpacing.responsivePadding(context);

    return Align(
      alignment: alignment,
      child: Container(
        constraints: BoxConstraints(maxWidth: maxWidth),
        padding: effectivePadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: crossAxisAlignment,
          children: [child],
        ),
      ),
    );
  }
}
