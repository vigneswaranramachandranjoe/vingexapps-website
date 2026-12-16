import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/config/navigation_config.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_icons.dart';
import '../../core/responsive/responsive_helpers.dart';
import '../../core/theme/app_colors.dart';
import 'brand_wordmark.dart';
import 'mobile_nav_overlay.dart';
import 'nav_item_widget.dart';
import 'page_container.dart';
import 'primary_button.dart';

/// Premium website header navigation bar supporting transparent hero overlay mode
/// and responsive mobile drawer navigation.
class AppHeader extends StatefulWidget implements PreferredSizeWidget {
  final bool isTransparent;

  const AppHeader({
    super.key,
    this.isTransparent = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(88);

  @override
  State<AppHeader> createState() => _AppHeaderState();
}

class _AppHeaderState extends State<AppHeader> {
  OverlayEntry? _overlayEntry;

  void _openMobileMenu(String currentRoute) {
    if (_overlayEntry != null) return;
    _overlayEntry = OverlayEntry(
      builder: (context) => MobileNavOverlay(
        currentRoute: currentRoute,
        onClose: _closeMobileMenu,
        onNavigate: (route) {
          _closeMobileMenu();
          if (mounted) context.go(route);
        },
      ),
    );
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _closeMobileMenu() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile || context.isTablet;
    final currentRoute = GoRouterState.of(context).matchedLocation;
    final isDarkHeader = widget.isTransparent;

    final bgColor = isDarkHeader ? Colors.transparent : AppColors.background;
    final borderColor = isDarkHeader ? AppColors.white.withValues(alpha: 0.12) : AppColors.border;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeInOut,
      height: 88,
      decoration: BoxDecoration(
        color: bgColor,
        boxShadow: isDarkHeader ? const [] : [
          BoxShadow(color: AppColors.black.withValues(alpha: 0.045), blurRadius: 12, offset: const Offset(0, 3)),
        ],
        border: Border(
          bottom: BorderSide(color: borderColor, width: 1),
        ),
      ),
      child: PageContainer(
        maxWidth: 1440,
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Brand Wordmark Logo
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => context.go(AppConstants.routeHome),
                child: BrandWordmark(
                  fontSize: 20,
                  isDark: isDarkHeader,
                ),
              ),
            ),
            // Navigation Links (Desktop & Laptop)
            if (!isMobile)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: NavigationConfig.mainNavItems.map((item) {
                  final isActive = currentRoute == item.route;
                  return NavItemWidget(
                    item: item,
                    isActive: isActive,
                    isDark: isDarkHeader,
                    onTap: () => context.go(item.route),
                  );
                }).toList(),
              ),
            // Right Action CTA (Desktop) or Mobile Menu Trigger
            if (!isMobile)
              _buildHeaderCta(context, isDarkHeader)
            else
              IconButton(
                icon: Icon(
                  AppIcons.menu,
                  color: isDarkHeader ? AppColors.white : AppColors.primaryText,
                  size: 26,
                ),
                onPressed: () => _openMobileMenu(currentRoute),
                tooltip: 'Open Menu',
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCta(BuildContext context, bool isDark) {
    if (isDark) {
      // White contrast CTA button for dark transparent navbar
      return PrimaryButton(
        text: 'Start a Project',
        size: AppButtonSize.medium,
        trailingIcon: AppIcons.arrowRight,
        onPressed: () => context.go(AppConstants.routeContact),
      );
    }

    return PrimaryButton(
      text: 'Start a Project',
      size: AppButtonSize.medium,
      trailingIcon: AppIcons.arrowRight,
      onPressed: () => context.go(AppConstants.routeContact),
    );
  }
}
