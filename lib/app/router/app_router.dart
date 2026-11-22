import 'package:go_router/go_router.dart';
import '../../core/constants/app_constants.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/about/presentation/pages/about_page.dart';
import '../../features/services/presentation/pages/services_page.dart';
import '../../features/solutions/presentation/pages/solutions_page.dart';
import '../../features/portfolio/presentation/pages/portfolio_page.dart';
import '../../features/contact/presentation/pages/contact_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppConstants.routeHome,
    routes: [
      GoRoute(
        path: AppConstants.routeHome,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppConstants.routeAbout,
        builder: (context, state) => const AboutPage(),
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
        path: AppConstants.routePortfolio,
        builder: (context, state) => const PortfolioPage(),
      ),
      GoRoute(
        path: AppConstants.routeContact,
        builder: (context, state) => const ContactPage(),
      ),
    ],
    errorBuilder: (context, state) => const HomePage(),
  );
}
