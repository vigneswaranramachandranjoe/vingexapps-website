import 'package:flutter/material.dart';
import '../../../../shared/layouts/main_layout.dart';
import '../widgets/custom_solutions_section.dart';
import '../widgets/industries_section.dart';
import '../widgets/solutions_cta.dart';
import '../widgets/solutions_hero.dart';
import '../widgets/solutions_overview.dart';
import '../widgets/solutions_process_section.dart';

/// Complete, premium Solutions Page for VingnxApps.
class SolutionsPage extends StatelessWidget {
  const SolutionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      transparentHeader: false,
      child: Column(
        children: [
          SolutionsHero(),
          SolutionsOverview(),
          IndustriesSection(),
          CustomSolutionsSection(),
          SolutionsProcessSection(),
          SolutionsCta(),
        ],
      ),
    );
  }
}
