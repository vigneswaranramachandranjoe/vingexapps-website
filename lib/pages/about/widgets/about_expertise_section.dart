import 'package:flutter/material.dart';
import 'package:vignexappsite/shared/widgets/feature_card.dart';
import '../../../core/animations/animation_widgets.dart';
import '../../../core/animations/app_animations.dart';
import '../../../core/responsive/responsive_helpers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/section_container.dart';
import '../../../shared/widgets/section_heading.dart';
import '../data/about_data.dart';

/// Our Expertise Section on the About Page.
class AboutExpertiseSection extends StatelessWidget {
  const AboutExpertiseSection({super.key});

  @override
  Widget build(BuildContext context) {
    final columnCount = context.responsiveColumnCount(
      mobile: 1,
      tablet: 2,
      laptop: 3,
      desktop: 3,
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
              eyebrow: 'OUR EXPERTISE',
              title: 'Core Technical Capabilities',
              description: 'We bring end-to-end software engineering capabilities across web, mobile, custom software, and intelligent AI integrations.',
            ),
            AppSpacing.vXxl,
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: AboutData.expertise.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columnCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                mainAxisExtent: 204,
              ),
              itemBuilder: (context, index) {
                final item = AboutData.expertise[index];
                return FeatureCard(
                  icon: item.icon,
                  label: 'EXPERTISE',
                  title: item.title,
                  subtitle: item.tag,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
