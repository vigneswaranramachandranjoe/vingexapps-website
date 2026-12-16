import 'package:flutter/material.dart';
import '../../../core/constants/app_icons.dart';

class DetailedServiceData {
  final String id;
  final String number;
  final String categoryName;
  final String title;
  final String description;
  final List<String> capabilities;
  final List<String> technologies;
  final IconData icon;

  const DetailedServiceData({
    required this.id,
    required this.number,
    required this.categoryName,
    required this.title,
    required this.description,
    required this.capabilities,
    this.technologies = const [],
    required this.icon,
  });
}

class TechCapabilityGroup {
  final String category;
  final IconData icon;
  final List<String> technologies;

  const TechCapabilityGroup({
    required this.category,
    required this.icon,
    required this.technologies,
  });
}

class ProcessItemData {
  final String number;
  final String title;
  final String description;

  const ProcessItemData({
    required this.number,
    required this.title,
    required this.description,
  });
}

class ServicesData {
  static const List<DetailedServiceData> detailedServices = [
    DetailedServiceData(
      id: 'mobile-dev',
      number: '01',
      categoryName: 'Mobile Application Development',
      title: 'Mobile experiences built for people.',
      description: 'We develop modern mobile applications designed around usability, performance, and real-world business requirements.',
      capabilities: [
        'Android application development',
        'iOS application development',
        'Cross-platform applications',
        'Business applications',
        'Mobile application integrations',
        'API integration',
        'Push notifications',
        'Application maintenance',
      ],
      technologies: ['Flutter', 'Dart'],
      icon: AppIcons.mobile,
    ),
    DetailedServiceData(
      id: 'web-dev',
      number: '02',
      categoryName: 'Web Development',
      title: 'Websites and platforms that work.',
      description: 'We create responsive websites and web applications that combine thoughtful design, reliable functionality, and scalable architecture.',
      capabilities: [
        'Corporate websites',
        'Business websites',
        'Web applications',
        'Responsive interfaces',
        'Dashboard development',
        'API integration',
        'Frontend development',
        'Backend integration',
      ],
      technologies: ['HTML', 'CSS', 'JavaScript', 'TypeScript'],
      icon: AppIcons.web,
    ),
    DetailedServiceData(
      id: 'custom-software',
      number: '03',
      categoryName: 'Custom Software Development',
      title: 'Software designed around your business.',
      description: 'We build custom software solutions tailored to business processes, operational requirements, and specific challenges.',
      capabilities: [
        'Business management software',
        'Internal business tools',
        'Enterprise applications',
        'Workflow systems',
        'Management dashboards',
        'Data management systems',
        'Custom integrations',
      ],
      technologies: ['Python', 'FastAPI', 'Django', 'Node.js'],
      icon: AppIcons.code,
    ),
    DetailedServiceData(
      id: 'ai-ml',
      number: '04',
      categoryName: 'Artificial Intelligence & Machine Learning',
      title: 'Making technology more intelligent.',
      description: 'We develop and integrate intelligent technologies that help applications automate tasks, analyze information, and create better digital experiences.',
      capabilities: [
        'AI-powered applications',
        'AI model integration',
        'Machine learning solutions',
        'Computer vision',
        'Intelligent automation',
        'AI APIs',
        'Data processing',
        'AI-assisted workflows',
      ],
      technologies: ['Machine Learning', 'Computer Vision', 'AI Integration', 'Automation'],
      icon: Icons.psychology_outlined,
    ),
    DetailedServiceData(
      id: 'ui-ux',
      number: '05',
      categoryName: 'UI/UX & Product Design',
      title: 'Digital experiences designed with purpose.',
      description: 'We create intuitive, accessible, and thoughtfully designed interfaces that connect user needs with business goals.',
      capabilities: [
        'User interface design',
        'User experience design',
        'Responsive design',
        'Design systems',
        'Wireframing',
        'Prototyping',
        'Application design',
        'Website design',
      ],
      technologies: ['Design Systems', 'Wireframing', 'Prototyping', 'Accessibility'],
      icon: Icons.palette_outlined,
    ),
    DetailedServiceData(
      id: 'automation',
      number: '06',
      categoryName: 'Business Automation & Integration',
      title: 'Connecting systems. Simplifying workflows.',
      description: 'We help businesses simplify repetitive processes and connect digital systems through automation and integrations.',
      capabilities: [
        'API integrations',
        'Workflow automation',
        'Third-party integrations',
        'System connectivity',
        'Data synchronization',
        'Business process optimization',
        'Automated workflows',
      ],
      technologies: ['REST APIs', 'Webhooks', 'Cloud Automation', 'Data Sync'],
      icon: Icons.auto_mode_outlined,
    ),
  ];

  static const List<TechCapabilityGroup> capabilityGroups = [
    TechCapabilityGroup(
      category: 'MOBILE',
      icon: Icons.smartphone_outlined,
      technologies: ['Flutter', 'Dart'],
    ),
    TechCapabilityGroup(
      category: 'WEB',
      icon: Icons.language_outlined,
      technologies: ['HTML', 'CSS', 'JavaScript', 'TypeScript'],
    ),
    TechCapabilityGroup(
      category: 'BACKEND',
      icon: Icons.dns_outlined,
      technologies: ['Python', 'FastAPI', 'Django', 'Node.js'],
    ),
    TechCapabilityGroup(
      category: 'DATABASE',
      icon: Icons.storage_outlined,
      technologies: ['Firebase', 'SQL', 'NoSQL'],
    ),
    TechCapabilityGroup(
      category: 'AI & AUTOMATION',
      icon: Icons.psychology_outlined,
      technologies: ['Machine Learning', 'Computer Vision', 'AI Integration', 'Automation'],
    ),
  ];

  static const List<ProcessItemData> processSteps = [
    ProcessItemData(
      number: '01',
      title: 'Discovery',
      description: 'Understanding your business, requirements, challenges, and goals.',
    ),
    ProcessItemData(
      number: '02',
      title: 'Planning & Design',
      description: 'Defining the solution, architecture, experience, and project direction.',
    ),
    ProcessItemData(
      number: '03',
      title: 'Development',
      description: 'Building, testing, and refining your solution with attention to quality.',
    ),
    ProcessItemData(
      number: '04',
      title: 'Delivery',
      description: 'Launching your solution and preparing it for real-world use.',
    ),
    ProcessItemData(
      number: '05',
      title: 'Continuous Improvement',
      description: 'Supporting improvements, maintenance, and future development as your needs evolve.',
    ),
  ];
}
