import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/config/navigation_config.dart';
import '../../core/animations/app_animations.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import 'brand_wordmark.dart';
import 'primary_button.dart';

/// Fullscreen mobile navigation overlay with smooth animated slide & fade transition.
class MobileNavOverlay extends StatefulWidget {
  final VoidCallback onClose;

  const MobileNavOverlay({
    super.key,
    required this.onClose,
  });

  @override
  State<MobileNavOverlay> createState() => _MobileNavOverlayState();
}

class _MobileNavOverlayState extends State<MobileNavOverlay> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppAnimations.normal,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: AppAnimations.defaultCurve,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.05),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: AppAnimations.defaultCurve,
    ));

    _controller.forward();
  }

  void _handleClose() async {
    await _controller.reverse();
    widget.onClose();
  }

  void _navigateTo(String route) async {
    await _controller.reverse();
    widget.onClose();
    if (mounted) {
      context.go(route);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentRoute = GoRouterState.of(context).matchedLocation;

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Material(
          color: AppColors.background,
          child: SafeArea(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Header Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => _navigateTo(AppConstants.routeHome),
                        child: const BrandWordmark(fontSize: 22),
                      ),
                      IconButton(
                        icon: const Icon(AppIcons.close, size: 28, color: AppColors.primaryText),
                        onPressed: _handleClose,
                        tooltip: 'Close Menu',
                      ),
                    ],
                  ),
                  AppSpacing.vXxl,
                  // Nav Items List
                  Expanded(
                    child: ListView.separated(
                      itemCount: NavigationConfig.mainNavItems.length,
                      separatorBuilder: (_, __) => const Divider(color: AppColors.border, height: 1),
                      itemBuilder: (context, index) {
                        final item = NavigationConfig.mainNavItems[index];
                        final isActive = currentRoute == item.route;

                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(vertical: 8),
                          title: Text(
                            item.title,
                            style: AppTypography.h3.copyWith(
                              color: isActive ? AppColors.accent : AppColors.primaryText,
                              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                            ),
                          ),
                          trailing: Icon(
                            AppIcons.chevronRight,
                            color: isActive ? AppColors.accent : AppColors.secondaryText,
                            size: 20,
                          ),
                          onTap: () => _navigateTo(item.route),
                        );
                      },
                    ),
                  ),
                  AppSpacing.vLg,
                  // Mobile CTA
                  PrimaryButton(
                    text: 'Start a Project',
                    fullWidth: true,
                    size: AppButtonSize.large,
                    trailingIcon: AppIcons.arrowRight,
                    onPressed: () => _navigateTo(AppConstants.routeContact),
                  ),
                  AppSpacing.vLg,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
