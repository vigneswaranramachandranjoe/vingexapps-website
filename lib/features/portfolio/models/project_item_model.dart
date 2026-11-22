import 'package:flutter/material.dart';

enum ProjectCategory {
  all(label: 'All Projects'),
  mobile(label: 'Mobile Applications'),
  web(label: 'Web Applications'),
  software(label: 'Software Solutions'),
  ai(label: 'AI & Technology');

  final String label;
  const ProjectCategory({required this.label});
}

class ProjectItemModel {
  final String id;
  final String title;
  final String tagline;
  final String description;
  final String challenge;
  final String solution;
  final ProjectCategory category;
  final List<String> technologies;
  final List<String> features;
  final String year;
  final bool isFeatured;
  final String? projectUrl;
  final String? githubUrl;
  final Color themeColor;
  final IconData categoryIcon;

  const ProjectItemModel({
    required this.id,
    required this.title,
    required this.tagline,
    required this.description,
    required this.challenge,
    required this.solution,
    required this.category,
    required this.technologies,
    required this.features,
    required this.year,
    this.isFeatured = false,
    this.projectUrl,
    this.githubUrl,
    required this.themeColor,
    required this.categoryIcon,
  });
}
