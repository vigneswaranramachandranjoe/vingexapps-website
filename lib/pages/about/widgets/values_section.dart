import 'package:flutter/material.dart';
import '../../../core/animations/animation_widgets.dart';
import '../../../core/animations/app_animations.dart';
import '../../../core/responsive/responsive_helpers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/feature_card.dart';
import '../../../shared/widgets/section_container.dart';
import '../../../shared/widgets/section_heading.dart';
import '../data/about_data.dart';

/// Our Values Section displaying the 5 corporate principles in a grid.
class ValuesSection extends StatelessWidget {
  const ValuesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final columnCount = context.responsiveColumnCount(
      mobile: 1,
      tablet: 2,
      laptop: 3,
      desktop: 3,
    );

    return SectionContainer(
      backgroundColor: AppColors.surface,
      child: SlideIn(
        direction: SlideDirection.up,
        distance: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeading(
              eyebrow: 'OUR VALUES',
              title: 'Principles that guide our work.',
              description: 'Our core values define how we approach software development, client relationships, and technological growth.',
            ),
            AppSpacing.vXxl,
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: AboutData.values.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columnCount,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                mainAxisExtent: 240,
              ),
              itemBuilder: (context, index) {
                final item = AboutData.values[index];
                return FeatureCard(
                  icon: item.icon,
                  label: 'VALUE',
                  title: item.title,
                  subtitle: item.description,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
