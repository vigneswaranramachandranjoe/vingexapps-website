import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';
import '../../data/services_data.dart';

/// Service Detail Section containing dedicated content blocks for each of the six services.
class ServiceDetailSection extends StatelessWidget {
  final Map<String, GlobalKey> serviceKeys;

  const ServiceDetailSection({
    super.key,
    required this.serviceKeys,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(ServicesData.detailedServices.length, (index) {
        final service = ServicesData.detailedServices[index];
        final isEven = index.isEven;

        return Container(
          key: serviceKeys[service.id],
          child: SectionContainer(
            backgroundColor: isEven ? AppColors.background : AppColors.surface,
            child: SlideIn(
              direction: SlideDirection.up,
              distance: 24,
              child: _SingleServiceBlock(service: service),
            ),
          ),
        );
      }),
    );
  }
}

class _SingleServiceBlock extends StatelessWidget {
  final DetailedServiceData service;

  const _SingleServiceBlock({required this.service});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final isTablet = context.isTablet;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Category Header
        Row(
          children: [
            Text(
              service.number,
              style: AppTypography.eyebrow.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(width: 12),
            Container(
              height: 14,
              width: 1,
              color: AppColors.border,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                service.categoryName.toUpperCase(),
                style: AppTypography.eyebrow.copyWith(
                  color: AppColors.primaryText,
                ),
              ),
            ),
          ],
        ),
        AppSpacing.vLg,
        // Title & Description Layout
        if (isMobile || isTablet) ...[
          Text(
            service.title,
            style: AppTypography.responsiveH1(context).copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          AppSpacing.vMd,
          Text(
            service.description,
            style: AppTypography.bodyLarge.copyWith(
              color: AppColors.secondaryText,
            ),
          ),
          AppSpacing.vXl,
          _buildCapabilitiesList(service.capabilities),
          if (service.technologies.isNotEmpty) ...[
            AppSpacing.vLg,
            _buildTechRow(service.technologies),
          ],
        ] else ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column: Title & Main Statement
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.title,
                      style: AppTypography.responsiveH1(context).copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    AppSpacing.vLg,
                    Text(
                      service.description,
                      style: AppTypography.bodyLarge.copyWith(
                        color: AppColors.secondaryText,
                        height: 1.6,
                      ),
                    ),
                    // if (service.technologies.isNotEmpty) ...[
                    //   AppSpacing.vXl,
                    //   _buildTechRow(service.technologies),
                    // ],
                  ],
                ),
              ),
              AppSpacing.hXxl,
              // Right Column: Key Capabilities Grid
              Expanded(
                flex: 6,
                child: Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: AppColors.surface == AppColors.background ? AppColors.surface : AppColors.background.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(8),
                    border: const Border.fromBorderSide(BorderSide(color: AppColors.border, width: 1)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CAPABILITIES',
                        style: AppTypography.eyebrow.copyWith(
                          fontSize: 11,
                          letterSpacing: 1.2,
                          color: AppColors.primaryText,
                        ),
                      ),
                      AppSpacing.vLg,
                      _buildCapabilitiesGrid(service.capabilities),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildCapabilitiesList(List<String> capabilities) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CAPABILITIES',
          style: AppTypography.eyebrow.copyWith(
            fontSize: 11,
            color: AppColors.primaryText,
          ),
        ),
        AppSpacing.vMd,
        ...capabilities.map((cap) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(
                      Icons.check_circle_outline,
                      size: 16,
                      color: AppColors.accent,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      cap,
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.primaryText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildCapabilitiesGrid(List<String> capabilities) {
    return Wrap(
      spacing: 16,
      runSpacing: 14,
      children: capabilities.map((cap) {
        return SizedBox(
          width: 240,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Icon(
                  Icons.check_circle_outline,
                  size: 16,
                  color: AppColors.accent,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  cap,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.primaryText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTechRow(List<String> technologies) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'TECH:',
          style: AppTypography.caption.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: 1.0,
            color: AppColors.mutedText,
          ),
        ),
        const SizedBox(width: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: technologies.map((tech) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.accentLight,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.accent.withValues(alpha: 0.3), width: 1),
              ),
              child: Text(
                tech,
                style: AppTypography.caption.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.accentDark,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
