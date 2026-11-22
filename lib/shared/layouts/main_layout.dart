import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  final bool transparentHeader;

  const MainLayout({
    super.key,
    required this.child,
    this.transparentHeader = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: transparentHeader,
      backgroundColor: AppColors.primaryBackground,
      appBar: AppHeader(isTransparent: transparentHeader),
      body: SingleChildScrollView(
        child: Column(
          children: [
            child,
            const AppFooter(),
          ],
        ),
      ),
    );
  }
}
