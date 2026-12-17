import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../pages/home_page.dart';
import '../../pages/about_page.dart';
import '../../pages/services_page.dart';
import '../../pages/solutions_page.dart';
import '../../pages/contact_page.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppConstants.routeHome,
    routes: [
      GoRoute(
        path: AppConstants.routeHome,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppConstants.routeServices,
        builder: (context, state) => const ServicesPage(),
      ),
      GoRoute(
        path: AppConstants.routeSolutions,
        builder: (context, state) => const SolutionsPage(),
      ),
      GoRoute(
        path: AppConstants.routeAbout,
        builder: (context, state) => const AboutPage(),
      ),
      GoRoute(
        path: AppConstants.routeContact,
        builder: (context, state) => const ContactPage(),
      ),
    ],
    errorBuilder: (context, state) => const HomePage(),
  );
}
