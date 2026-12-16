import 'package:flutter/material.dart';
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

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_handleScroll);
  }

  void _handleScroll() {
    final shouldShowBackground = _scrollController.offset > 24;
    if (shouldShowBackground != _hasScrolled) {
      setState(() => _hasScrolled = shouldShowBackground);
    }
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
