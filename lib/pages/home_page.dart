import 'package:flutter/material.dart';
import '../shared/layouts/main_layout.dart';
import './home/widgets/contact_cta_section.dart';
import './home/widgets/hero_section.dart';
import './home/widgets/our_approach_section.dart';
import './home/widgets/services_section.dart';
import './home/widgets/what_we_build_section.dart';
import './home/widgets/what_we_do_section.dart';

/// Vignex Apps Homepage featuring Hero, What We Do, Our Services,
/// What We Build, Our Approach, Contact CTA, and Site Footer.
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
          ContactCtaSection(),
        ],
      ),
    );
  }
}
