import 'package:flutter/material.dart';
import '../../../core/constants/app_icons.dart';

class SolutionCategoryData {
  final String id;
  final String number;
  final String title;
  final String description;
  final List<String> examples;
  final IconData icon;

  const SolutionCategoryData({
    required this.id,
    required this.number,
    required this.title,
    required this.description,
    required this.examples,
    required this.icon,
  });
}

class IndustryData {
  final String title;
  final String tag;
  final IconData icon;

  const IndustryData({
    required this.title,
    required this.tag,
    required this.icon,
  });
}

class CustomPillarData {
  final String title;
  final String description;
  final IconData icon;

  const CustomPillarData({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class SolutionProcessItem {
  final String number;
  final String title;
  final String description;

  const SolutionProcessItem({
    required this.number,
    required this.title,
    required this.description,
  });
}

class SolutionsData {
  static const List<SolutionCategoryData> solutionCategories = [
    SolutionCategoryData(
      id: 'business-management',
      number: '01',
      title: 'Business Management Systems',
      description: 'Centralize business operations through custom digital platforms designed to improve visibility, organization, and efficiency.',
      examples: [
        'Business management platforms',
        'Internal management systems',
        'Operations dashboards',
        'Employee management systems',
        'Administrative platforms',
      ],
      icon: Icons.business_center_outlined,
    ),
    SolutionCategoryData(
      id: 'ecommerce-solutions',
      number: '02',
      title: 'E-Commerce Solutions',
      description: 'Build digital commerce experiences that help businesses showcase products, manage operations, and serve customers online.',
      examples: [
        'Online stores',
        'Product catalogs',
        'Shopping experiences',
        'Order management',
        'Inventory integration',
        'E-commerce platforms',
      ],
      icon: Icons.shopping_bag_outlined,
    ),
    SolutionCategoryData(
      id: 'booking-appointment',
      number: '03',
      title: 'Booking & Appointment Platforms',
      description: 'Make scheduling and service management easier through digital booking systems tailored to your business.',
      examples: [
        'Appointment scheduling',
        'Reservation platforms',
        'Service booking',
        'Availability management',
        'Booking dashboards',
      ],
      icon: Icons.calendar_today_outlined,
    ),
    SolutionCategoryData(
      id: 'enterprise-workflow',
      number: '04',
      title: 'Enterprise & Workflow Solutions',
      description: 'Connect business processes and create digital systems that support complex operational requirements.',
      examples: [
        'Enterprise applications',
        'Workflow management',
        'Approval systems',
        'Business process automation',
        'Operational platforms',
      ],
      icon: Icons.corporate_fare_outlined,
    ),
    SolutionCategoryData(
      id: 'customer-relationship',
      number: '05',
      title: 'Customer & Relationship Management',
      description: 'Help businesses organize customer information, manage interactions, and improve customer experiences.',
      examples: [
        'Customer management platforms',
        'CRM applications',
        'Customer dashboards',
        'Communication workflows',
        'Customer data management',
      ],
      icon: Icons.people_outline,
    ),
    SolutionCategoryData(
      id: 'ai-solutions',
      number: '06',
      title: 'AI-Powered Solutions',
      description: 'Integrate intelligent technologies into digital products and workflows to automate tasks and enhance capabilities.',
      examples: [
        'AI-powered applications',
        'AI assistants',
        'Intelligent document processing',
        'Computer vision applications',
        'AI integrations',
        'Automated information processing',
      ],
      icon: Icons.auto_awesome_outlined,
    ),
    SolutionCategoryData(
      id: 'mobile-business',
      number: '07',
      title: 'Mobile Business Solutions',
      description: 'Give teams and customers access to business services through modern mobile applications.',
      examples: [
        'Business mobile apps',
        'Employee applications',
        'Customer applications',
        'Field operations apps',
        'Mobile dashboards',
      ],
      icon: AppIcons.mobile,
    ),
    SolutionCategoryData(
      id: 'custom-platforms',
      number: '08',
      title: 'Custom Digital Platforms',
      description: 'Create tailored platforms that combine multiple features, systems, and workflows into a unified digital experience.',
      examples: [
        'Custom portals',
        'Digital platforms',
        'SaaS applications',
        'Multi-module applications',
        'Integrated business platforms',
      ],
      icon: Icons.layers_outlined,
    ),
  ];

  static const List<IndustryData> targetIndustries = [
    IndustryData(
      title: 'Retail & Commerce',
      tag: 'Digital Stores & Inventory',
      icon: Icons.storefront_outlined,
    ),
    IndustryData(
      title: 'Healthcare & Wellness',
      tag: 'Care Management & Scheduling',
      icon: Icons.health_and_safety_outlined,
    ),
    IndustryData(
      title: 'Education & Learning',
      tag: 'Learning Platforms & Portals',
      icon: Icons.school_outlined,
    ),
    IndustryData(
      title: 'Hospitality & Services',
      tag: 'Reservations & Service Desk',
      icon: Icons.hotel_outlined,
    ),
    IndustryData(
      title: 'Professional Services',
      tag: 'Client Portals & Operations',
      icon: Icons.work_outline,
    ),
    IndustryData(
      title: 'Logistics & Supply Chain',
      tag: 'Tracking & Dispatch Tools',
      icon: Icons.local_shipping_outlined,
    ),
    IndustryData(
      title: 'Small & Medium Businesses',
      tag: 'Agile Business Software',
      icon: Icons.store_outlined,
    ),
    IndustryData(
      title: 'Enterprise Operations',
      tag: 'Scalable Systems Architecture',
      icon: Icons.domain_outlined,
    ),
  ];

  static const List<CustomPillarData> customPillars = [
    CustomPillarData(
      title: 'Tailored Functionality',
      description: 'Features engineered specifically for your operational workflows and business logic.',
      icon: Icons.tune_outlined,
    ),
    CustomPillarData(
      title: 'Flexible Architecture',
      description: 'Modular foundation built to accommodate future changes, integrations, and enhancements.',
      icon: Icons.architecture_outlined,
    ),
    CustomPillarData(
      title: 'Integration Capabilities',
      description: 'Seamless connectivity with existing APIs, databases, and third-party tools.',
      icon: Icons.hub_outlined,
    ),
    CustomPillarData(
      title: 'Scalable Development',
      description: 'Software built for performance and growth as user volume and data expand.',
      icon: Icons.trending_up_outlined,
    ),
    CustomPillarData(
      title: 'User-Focused Experience',
      description: 'Intuitive interface design prioritizing ease of use, clarity, and efficiency.',
      icon: Icons.touch_app_outlined,
    ),
  ];

  static const List<SolutionProcessItem> processSteps = [
    SolutionProcessItem(
      number: '01',
      title: 'Understand',
      description: 'Learn about your business, processes, and challenges.',
    ),
    SolutionProcessItem(
      number: '02',
      title: 'Define',
      description: 'Identify requirements and determine the right solution.',
    ),
    SolutionProcessItem(
      number: '03',
      title: 'Build',
      description: 'Design, develop, and test the solution.',
    ),
    SolutionProcessItem(
      number: '04',
      title: 'Implement',
      description: 'Deliver and integrate the solution into your workflow.',
    ),
    SolutionProcessItem(
      number: '05',
      title: 'Improve',
      description: 'Continue refining the solution as your business evolves.',
    ),
  ];
}
