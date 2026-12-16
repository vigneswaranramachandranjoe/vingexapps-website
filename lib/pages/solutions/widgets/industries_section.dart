import 'package:flutter/material.dart';
import '../../../core/animations/animation_widgets.dart';
import '../../../core/animations/app_animations.dart';
import '../../../core/responsive/responsive_helpers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/feature_card.dart';
import '../../../shared/widgets/section_container.dart';
import '../../../shared/widgets/section_heading.dart';
import '../data/solutions_data.dart';

/// Industry Flexibility Section demonstrating adaptable solutions across business domains.
class IndustriesSection extends StatelessWidget {
  const IndustriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final columnCount = context.responsiveColumnCount(
      mobile: 1,
      tablet: 2,
      laptop: 4,
      desktop: 4,
    );

    return SectionContainer(
      backgroundColor: AppColors.background,
      child: SlideIn(
        direction: SlideDirection.up,
        distance: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeading(
              eyebrow: 'INDUSTRY ADAPTABILITY',
              title: 'Technology adaptable to your industry.',
              description: 'We work with businesses across different sectors to understand their requirements and develop solutions that fit their operations.',
            ),
            AppSpacing.vXxl,
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: SolutionsData.targetIndustries.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columnCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                mainAxisExtent: 204,
              ),
              itemBuilder: (context, index) {
                final industry = SolutionsData.targetIndustries[index];
                return FeatureCard(
                  icon: industry.icon,
                  label: 'SECTOR',
                  title: industry.title,
                  subtitle: industry.tag,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
