import 'package:flutter/material.dart';

/// Data model representing a single navigation item in the website header or mobile drawer.
class NavigationItemModel {
  final String title;
  final String route;
  final bool isExternal;
  final IconData? icon;
  final String? badge;

  const NavigationItemModel({
    required this.title,
    required this.route,
    this.isExternal = false,
    this.icon,
    this.badge,
  });
}
