import '../../core/constants/app_constants.dart';
import '../../shared/models/navigation_item_model.dart';

/// Centralized configuration for main site navigation items.
class NavigationConfig {
  static const List<NavigationItemModel> mainNavItems = [
    NavigationItemModel(
      title: 'Home',
      route: AppConstants.routeHome,
    ),
    NavigationItemModel(
      title: 'Services',
      route: AppConstants.routeServices,
    ),
    NavigationItemModel(
      title: 'Solutions',
      route: AppConstants.routeSolutions,
    ),
    NavigationItemModel(
      title: 'Work',
      route: AppConstants.routePortfolio,
    ),
    NavigationItemModel(
      title: 'About',
      route: AppConstants.routeAbout,
    ),
    NavigationItemModel(
      title: 'Contact',
      route: AppConstants.routeContact,
    ),
  ];
}
