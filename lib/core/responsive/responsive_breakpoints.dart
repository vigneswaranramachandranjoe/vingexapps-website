/// Centralized screen width breakpoints for VignexApps responsive layouts.
class ResponsiveBreakpoints {
  static const double mobile = 600;
  static const double tablet = 768;
  static const double laptop = 1024;
  static const double desktop = 1440;
  static const double largeDesktop = 1920;

  static bool isMobile(double width) => width < tablet;
  static bool isTablet(double width) => width >= tablet && width < laptop;
  static bool isLaptop(double width) => width >= laptop && width < desktop;
  static bool isDesktop(double width) => width >= desktop && width < largeDesktop;
  static bool isLargeDesktop(double width) => width >= largeDesktop;
}

enum ResponsiveDeviceType {
  mobile,
  tablet,
  laptop,
  desktop,
  largeDesktop,
}
