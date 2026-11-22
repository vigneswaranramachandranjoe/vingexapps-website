import 'package:flutter/material.dart';
import '../../../core/constants/app_icons.dart';

class ValueItemData {
  final String title;
  final String description;
  final IconData icon;

  const ValueItemData({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class ExpertiseItemData {
  final String title;
  final String tag;
  final IconData icon;

  const ExpertiseItemData({
    required this.title,
    required this.tag,
    required this.icon,
  });
}

class ApproachPillarData {
  final String number;
  final String title;
  final String description;
  final IconData icon;

  const ApproachPillarData({
    required this.number,
    required this.title,
    required this.description,
    required this.icon,
  });
}

class AboutData {
  static const String missionText =
      'To create meaningful digital solutions by combining technology, creativity, and engineering to help businesses grow and simplify everyday challenges.';

  static const String visionText =
      'To become a trusted technology partner for businesses by delivering innovative, reliable, and accessible digital experiences.';

  static const List<ValueItemData> values = [
    ValueItemData(
      title: 'Innovation',
      description: 'We continuously explore new technologies and ideas to create better digital solutions.',
      icon: Icons.lightbulb_outlined,
    ),
    ValueItemData(
      title: 'Quality',
      description: 'We focus on building reliable, maintainable, and well-designed software.',
      icon: Icons.high_quality_outlined,
    ),
    ValueItemData(
      title: 'Collaboration',
      description: 'We believe the best solutions come from understanding people and working together.',
      icon: Icons.groups_outlined,
    ),
    ValueItemData(
      title: 'Integrity',
      description: 'We value transparency, responsibility, and trust in every interaction.',
      icon: Icons.verified_user_outlined,
    ),
    ValueItemData(
      title: 'Continuous Learning',
      description: 'We evolve our skills, technologies, and approaches to stay ready for the future.',
      icon: Icons.auto_stories_outlined,
    ),
  ];

  static const List<ExpertiseItemData> expertise = [
    ExpertiseItemData(
      title: 'Mobile Application Development',
      tag: 'Android & iOS (Flutter)',
      icon: AppIcons.mobile,
    ),
    ExpertiseItemData(
      title: 'Web Application Development',
      tag: 'Responsive & Scalable Web',
      icon: AppIcons.web,
    ),
    ExpertiseItemData(
      title: 'Custom Software Development',
      tag: 'Operational Business Platforms',
      icon: AppIcons.code,
    ),
    ExpertiseItemData(
      title: 'Artificial Intelligence & ML',
      tag: 'Intelligent Applications & Integration',
      icon: Icons.psychology_outlined,
    ),
    ExpertiseItemData(
      title: 'UI/UX & Product Design',
      tag: 'User-Centered Experiences',
      icon: Icons.palette_outlined,
    ),
    ExpertiseItemData(
      title: 'Business Automation',
      tag: 'Workflow Simplification',
      icon: Icons.auto_mode_outlined,
    ),
    ExpertiseItemData(
      title: 'API & System Integration',
      tag: 'Unified Ecosystems',
      icon: Icons.hub_outlined,
    ),
  ];

  static const List<ApproachPillarData> whyChooseUs = [
    ApproachPillarData(
      number: '01',
      title: 'Solutions Tailored to Your Needs',
      description: 'We build solutions based on your business requirements rather than forcing generic approaches.',
      icon: Icons.tune_outlined,
    ),
    ApproachPillarData(
      number: '02',
      title: 'Technology That Makes Sense',
      description: 'We choose technologies based on the actual problem and project requirements.',
      icon: Icons.architecture_outlined,
    ),
    ApproachPillarData(
      number: '03',
      title: 'User-Focused Design',
      description: 'We create intuitive digital experiences that make technology easier to use.',
      icon: Icons.touch_app_outlined,
    ),
    ApproachPillarData(
      number: '04',
      title: 'Scalable Development',
      description: 'We design software with maintainability and future growth in mind.',
      icon: Icons.trending_up_outlined,
    ),
    ApproachPillarData(
      number: '05',
      title: 'Clear Communication',
      description: 'We prioritize transparency and collaboration throughout the development process.',
      icon: Icons.forum_outlined,
    ),
  ];
}
