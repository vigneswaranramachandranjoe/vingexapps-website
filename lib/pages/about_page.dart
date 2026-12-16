import 'package:flutter/material.dart';
import '../shared/layouts/main_layout.dart';
import './about/widgets/about_cta.dart';
import './about/widgets/about_expertise_section.dart';
import './about/widgets/about_hero.dart';
import './about/widgets/company_introduction.dart';
import './about/widgets/mission_vision_section.dart';
import './about/widgets/values_section.dart';
import './about/widgets/why_vingnxapps_section.dart';

/// Complete, premium About Us Page for Vignex Apps.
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
          WhyVignexappsSection(),
          AboutCta(),
        ],
      ),
    );
  }
}
