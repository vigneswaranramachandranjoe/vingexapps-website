import 'package:flutter/material.dart';
import '../../../../app/config/contact_config.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

/// Contact Information Column displaying company contact details and social channels.
class ContactInformation extends StatelessWidget {
  const ContactInformation({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CONTACT DETAILS',
          style: AppTypography.eyebrow.copyWith(
            color: AppColors.accent,
          ),
        ),
        AppSpacing.vLg,
        Text(
          'Get in touch.',
          style: AppTypography.h1.copyWith(
            fontWeight: FontWeight.w800,
            fontSize: 32,
            letterSpacing: -0.8,
            color: AppColors.primaryText,
          ),
        ),
        AppSpacing.vMd,
        Text(
          "Whether you're starting a new project, looking for technical expertise, or exploring new possibilities, feel free to reach out.",
          style: AppTypography.bodyLarge.copyWith(
            color: AppColors.secondaryText,
            height: 1.6,
          ),
        ),
        AppSpacing.vXxl,

        // Contact Detail Items
        _ContactInfoTile(
          icon: Icons.email_outlined,
          title: 'EMAIL US',
          value: ContactConfig.email,
          onTap: () {},
        ),
        AppSpacing.vLg,
        _ContactInfoTile(
          icon: Icons.phone_outlined,
          title: 'CALL US',
          value: ContactConfig.phone,
          onTap: () {},
        ),
        AppSpacing.vLg,
        _ContactInfoTile(
          icon: Icons.location_on_outlined,
          title: 'LOCATION',
          value: ContactConfig.location,
          onTap: () {},
        ),
        AppSpacing.vXxl,

        // Social Links
        // Text(
        //   'FOLLOW OUR WORK',
        //   style: AppTypography.eyebrow.copyWith(
        //     fontSize: 11,
        //     color: AppColors.primaryText,
        //   ),
        // ),
        // AppSpacing.vLg,
        // Row(
        //   children: [
        //     _SocialPill(
        //       label: 'LinkedIn',
        //       icon: Icons.link_outlined,
        //       url: ContactConfig.linkedinUrl,
        //     ),
        //     const SizedBox(width: 10),
        //     _SocialPill(
        //       label: 'GitHub',
        //       icon: Icons.code_outlined,
        //       url: ContactConfig.githubUrl,
        //     ),
        //     const SizedBox(width: 10),
        //     _SocialPill(
        //       label: 'Twitter / X',
        //       icon: Icons.alternate_email_outlined,
        //       url: ContactConfig.twitterUrl,
        //     ),
        //   ],
        // ),
      ],
    );
  }
}

class _ContactInfoTile extends StatefulWidget {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback onTap;

  const _ContactInfoTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onTap,
  });

  @override
  State<_ContactInfoTile> createState() => _ContactInfoTileState();
}

class _ContactInfoTileState extends State<_ContactInfoTile> {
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
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: _isHovered ? AppColors.accentLight.withValues(alpha: 0.5) : AppColors.surface,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: _isHovered ? AppColors.accent : AppColors.border,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.accentLight,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(
                  widget.icon,
                  size: 20,
                  color: AppColors.accentDark,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: AppTypography.eyebrow.copyWith(
                        fontSize: 10,
                        color: AppColors.mutedText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.value,
                      style: AppTypography.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialPill extends StatefulWidget {
  final String label;
  final IconData icon;
  final String url;

  const _SocialPill({
    required this.label,
    required this.icon,
    required this.url,
  });

  @override
  State<_SocialPill> createState() => _SocialPillState();
}

class _SocialPillState extends State<_SocialPill> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () {},
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: _isHovered ? AppColors.accent : AppColors.surface,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: _isHovered ? AppColors.accent : AppColors.border,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                widget.icon,
                size: 14,
                color: _isHovered ? AppColors.white : AppColors.primaryText,
              ),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: AppTypography.caption.copyWith(
                  fontWeight: FontWeight.w600,
                  color: _isHovered ? AppColors.white : AppColors.primaryText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
