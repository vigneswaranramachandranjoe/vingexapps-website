import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/config/contact_config.dart';
import '../../core/constants/app_constants.dart';
import '../../core/responsive/responsive_helpers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import 'page_container.dart';
import 'section_divider.dart';

/// SiteFooter (AppFooter): Complete, premium dark footer for VingnxApps website.
/// Includes company branding, navigation links, services list, configurable contact details,
/// social channels, and copyright notice.
class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final isTablet = context.isTablet;

    return Container(
      width: double.infinity,
      color: AppColors.darkBackground,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? AppSpacing.sectionSmall : AppSpacing.section,
      ),
      child: PageContainer(
        maxWidth: AppSpacing.maxContentWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isMobile || isTablet)
              _buildMobileTabletFooter(context)
            else
              _buildDesktopFooter(context),
            AppSpacing.vXxl,
            const SectionDivider(isDark: true),
            AppSpacing.vLg,
            _buildBottomBar(context),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopFooter(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Column 1: Company Branding & Description
        Expanded(
          flex: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppConstants.appName,
                style: AppTypography.h3.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              AppSpacing.vMd,
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 320),
                child: Text(
                  'Building digital solutions through technology, creativity, and innovation.',
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.mutedText,
                    height: 1.6,
                  ),
                ),
              ),
              AppSpacing.vLg,
              Row(
                children: [
                  _SocialIconButton(
                    icon: Icons.link_outlined,
                    label: 'LinkedIn',
                    onTap: () {},
                  ),
                  const SizedBox(width: 12),
                  _SocialIconButton(
                    icon: Icons.code_outlined,
                    label: 'GitHub',
                    onTap: () {},
                  ),
                  const SizedBox(width: 12),
                  _SocialIconButton(
                    icon: Icons.alternate_email_outlined,
                    label: 'Twitter/X',
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),

        // Column 2: Company Navigation
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _footerSectionTitle('COMPANY'),
              AppSpacing.vLg,
              const _FooterNavLink(title: 'About Us', route: AppConstants.routeAbout),
              const _FooterNavLink(title: 'Services', route: AppConstants.routeServices),
              const _FooterNavLink(title: 'Solutions', route: AppConstants.routeSolutions),
              const _FooterNavLink(title: 'Our Work', route: AppConstants.routePortfolio),
              const _FooterNavLink(title: 'Contact', route: AppConstants.routeContact),
            ],
          ),
        ),

        // Column 3: Services Navigation
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _footerSectionTitle('SERVICES'),
              AppSpacing.vLg,
              const _FooterNavLink(title: 'Mobile Application Development', route: AppConstants.routeServices),
              const _FooterNavLink(title: 'Web Development', route: AppConstants.routeServices),
              const _FooterNavLink(title: 'Custom Software', route: AppConstants.routeServices),
              const _FooterNavLink(title: 'AI Solutions', route: AppConstants.routeServices),
              const _FooterNavLink(title: 'UI/UX Design', route: AppConstants.routeServices),
            ],
          ),
        ),

        // Column 4: Contact Information
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _footerSectionTitle('GET IN TOUCH'),
              AppSpacing.vLg,
              const _ContactDetailRow(
                icon: Icons.email_outlined,
                text: ContactConfig.email,
              ),
              const _ContactDetailRow(
                icon: Icons.phone_outlined,
                text: ContactConfig.phone,
              ),
              const _ContactDetailRow(
                icon: Icons.location_on_outlined,
                text: ContactConfig.location,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileTabletFooter(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Branding
        Text(
          AppConstants.appName,
          style: AppTypography.h3.copyWith(
            color: AppColors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
        AppSpacing.vMd,
        Text(
          'Building digital solutions through technology, creativity, and innovation.',
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.mutedText,
          ),
        ),
        AppSpacing.vXl,

        // Company Nav
        _footerSectionTitle('COMPANY'),
        AppSpacing.vMd,
        const _FooterNavLink(title: 'About Us', route: AppConstants.routeAbout),
        const _FooterNavLink(title: 'Services', route: AppConstants.routeServices),
        const _FooterNavLink(title: 'Solutions', route: AppConstants.routeSolutions),
        const _FooterNavLink(title: 'Our Work', route: AppConstants.routePortfolio),
        const _FooterNavLink(title: 'Contact', route: AppConstants.routeContact),

        AppSpacing.vXl,
        // Services Nav
        _footerSectionTitle('SERVICES'),
        AppSpacing.vMd,
        const _FooterNavLink(title: 'Mobile Application Development', route: AppConstants.routeServices),
        const _FooterNavLink(title: 'Web Development', route: AppConstants.routeServices),
        const _FooterNavLink(title: 'Custom Software', route: AppConstants.routeServices),
        const _FooterNavLink(title: 'AI Solutions', route: AppConstants.routeServices),
        const _FooterNavLink(title: 'UI/UX Design', route: AppConstants.routeServices),

        AppSpacing.vXl,
        // Contact Info
        _footerSectionTitle('GET IN TOUCH'),
        AppSpacing.vMd,
        const _ContactDetailRow(
          icon: Icons.email_outlined,
          text: ContactConfig.email,
        ),
        const _ContactDetailRow(
          icon: Icons.phone_outlined,
          text: ContactConfig.phone,
        ),
        const _ContactDetailRow(
          icon: Icons.location_on_outlined,
          text: ContactConfig.location,
        ),
      ],
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    final isMobile = context.isMobile;

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ContactConfig.copyrightText,
            style: AppTypography.caption.copyWith(
              color: AppColors.mutedText,
            ),
          ),
          AppSpacing.vMd,
          const Row(
            children: [
              _FooterNavLink(title: 'Privacy Policy', route: '#', paddingBottom: 0),
              AppSpacing.hLg,
              _FooterNavLink(title: 'Terms of Service', route: '#', paddingBottom: 0),
            ],
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          ContactConfig.copyrightText,
          style: AppTypography.caption.copyWith(
            color: AppColors.mutedText,
          ),
        ),
        const Row(
          children: [
            _FooterNavLink(title: 'Privacy Policy', route: '#', paddingBottom: 0),
            AppSpacing.hLg,
            _FooterNavLink(title: 'Terms of Service', route: '#', paddingBottom: 0),
          ],
        ),
      ],
    );
  }

  Widget _footerSectionTitle(String title) {
    return Text(
      title,
      style: AppTypography.eyebrow.copyWith(
        color: AppColors.accent,
        letterSpacing: 1.2,
      ),
    );
  }
}

class SiteFooter extends AppFooter {
  const SiteFooter({super.key});
}

class _FooterNavLink extends StatefulWidget {
  final String title;
  final String route;
  final double paddingBottom;

  const _FooterNavLink({
    required this.title,
    required this.route,
    this.paddingBottom = 10,
  });

  @override
  State<_FooterNavLink> createState() => _FooterNavLinkState();
}

class _FooterNavLinkState extends State<_FooterNavLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.paddingBottom),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          onTap: () {
            if (widget.route != '#') {
              context.go(widget.route);
            }
          },
          child: Text(
            widget.title,
            style: AppTypography.bodySmall.copyWith(
              color: _isHovered ? AppColors.white : AppColors.mutedText,
              fontWeight: _isHovered ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactDetailRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ContactDetailRow({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 16,
            color: AppColors.accent,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.mutedText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialIconButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SocialIconButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<_SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<_SocialIconButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _isHovered ? AppColors.accent : AppColors.surfaceDarkCard,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Icon(
            widget.icon,
            size: 16,
            color: _isHovered ? AppColors.white : AppColors.mutedText,
          ),
        ),
      ),
    );
  }
}
