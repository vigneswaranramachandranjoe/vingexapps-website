import 'package:flutter/material.dart';
import '../shared/layouts/main_layout.dart';
import './services/data/services_data.dart';
import './services/widgets/process_section.dart';
import './services/widgets/service_detail_section.dart';
import './services/widgets/services_cta.dart';
import './services/widgets/services_hero.dart';
import './services/widgets/services_overview.dart';

/// Complete, premium Services Page for Vignex Apps.
class ServicesPage extends StatefulWidget {
  const ServicesPage({super.key});

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  final Map<String, GlobalKey> _serviceKeys = {
    for (var service in ServicesData.detailedServices) service.id: GlobalKey(),
  };

  void _scrollToService(String serviceId) {
    final key = _serviceKeys[serviceId];
    if (key?.currentContext != null) {
      Scrollable.ensureVisible(
        key!.currentContext!,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      transparentHeader: false,
      child: Column(
        children: [
          const ServicesHero(),
          ServicesOverview(
            onServiceSelected: _scrollToService,
          ),
          ServiceDetailSection(
            serviceKeys: _serviceKeys,
          ),
          const ProcessSection(),
          const ServicesCta(),
        ],
      ),
    );
  }
}
