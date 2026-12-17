import 'package:flutter/material.dart';
import '../shared/layouts/main_layout.dart';
import './solutions/widgets/custom_solutions_section.dart';
import './solutions/widgets/industries_section.dart';
import './solutions/widgets/solutions_cta.dart';
import './solutions/widgets/solutions_hero.dart';
import './solutions/widgets/solutions_process_section.dart';

/// Complete, premium Solutions Page for Vignex Apps.
class SolutionsPage extends StatelessWidget {
  const SolutionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      transparentHeader: false,
      child: Column(
        children: [
          SolutionsHero(),
          IndustriesSection(),
          CustomSolutionsSection(),
          SolutionsProcessSection(),
          SolutionsCta(),
        ],
      ),
    );
  }
}
