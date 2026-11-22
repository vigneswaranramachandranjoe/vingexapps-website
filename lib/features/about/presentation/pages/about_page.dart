import 'package:flutter/material.dart';
import '../../../../shared/layouts/main_layout.dart';
import '../widgets/about_cta.dart';
import '../widgets/about_expertise_section.dart';
import '../widgets/about_hero.dart';
import '../widgets/company_introduction.dart';
import '../widgets/mission_vision_section.dart';
import '../widgets/values_section.dart';
import '../widgets/why_vingnxapps_section.dart';

/// Complete, premium About Us Page for VingnxApps.
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      transparentHeader: false,
      child: Column(
        children: [
          AboutHero(),
          CompanyIntroduction(),
          MissionVisionSection(),
          ValuesSection(),
          AboutExpertiseSection(),
          WhyVingnxappsSection(),
          AboutCta(),
        ],
      ),
    );
  }
}
