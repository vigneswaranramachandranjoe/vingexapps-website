import 'package:flutter/material.dart';
import '../../../../shared/layouts/main_layout.dart';
import '../widgets/contact_cta_section.dart';
import '../widgets/expertise_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/our_approach_section.dart';
import '../widgets/services_section.dart';
import '../widgets/what_we_build_section.dart';
import '../widgets/what_we_do_section.dart';

/// VingnxApps Homepage featuring Hero, What We Do, Our Services,
/// What We Build, Our Approach, Technology Expertise, Contact CTA, and Site Footer.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      child: Column(
        children: [
          HeroSection(),
          WhatWeDoSection(),
          ServicesSection(),
          WhatWeBuildSection(),
          OurApproachSection(),
          ExpertiseSection(),
          ContactCtaSection(),
        ],
      ),
    );
  }
}
