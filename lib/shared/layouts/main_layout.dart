import 'package:flutter/material.dart';
import 'package:vignexappsite/core/responsive/responsive_helpers.dart';
import '../../core/theme/app_colors.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';

class MainLayout extends StatefulWidget {
  final Widget child;
  final bool transparentHeader;

  const MainLayout({
    super.key,
    required this.child,
    this.transparentHeader = true,
  });

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  late final ScrollController _scrollController;
  bool _hasScrolled = false;
  bool _showTopButton = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_handleScroll);
  }

  void _handleScroll() {
    final shouldShowBackground = _scrollController.offset > 24;
    final shouldShowTopButton = _scrollController.offset > 300;
    if (shouldShowBackground != _hasScrolled ||
        shouldShowTopButton != _showTopButton) {
      setState(() {
        _hasScrolled = shouldShowBackground;
        _showTopButton = shouldShowTopButton;
      });
    }
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final useTransparentHeader = widget.transparentHeader && !_hasScrolled;

    return Scaffold(
      extendBodyBehindAppBar: widget.transparentHeader,
      backgroundColor: AppColors.primaryBackground,
      appBar: AppHeader(isTransparent: useTransparentHeader),
      floatingActionButton: _showTopButton && !context.isMobile
          ? Padding(
              padding: const EdgeInsets.all(50),
              child: FloatingActionButton(
                onPressed: _scrollToTop,
                backgroundColor: AppColors.accent,
                foregroundColor: AppColors.white,
                tooltip: 'Back to top',
                child: const Icon(Icons.arrow_upward),
              ),
            )
          : null,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            widget.child,
            const AppFooter(),
          ],
        ),
      ),
    );
  }
}
