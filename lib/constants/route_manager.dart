import 'package:lpr_driver/lpr_driver.dart';

class RouteManager {
  static String get initialRoute => SplashScreen.routeName;

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      /// splash
      case SplashScreen.routeName:
        return MaterialPageRoute(
          builder: SplashScreen.builder,
          settings: settings,
        );

      /// Onboarding
      case OnboardingScreen.routeName:
        return MaterialPageRoute(
          builder: OnboardingScreen.builder,
          settings: settings,
        );

      /// Login Screen
      case LoginScreen.routeName:
        return MaterialPageRoute(
          builder: LoginScreen.builder,
          settings: settings,
        );

      /// Otp Screen
      case OtpScreen.routeName:
        return MaterialPageRoute(
          builder: OtpScreen.builder,
          settings: settings,
        );

      /// History Screen
      case HistoryScreen.routeName:
        return MaterialPageRoute(
          builder: HistoryScreen.builder,
          settings: settings,
        );

      /// Schedule Screen
      case ScheduleScreen.routeName:
        return MaterialPageRoute(
          builder: ScheduleScreen.builder,
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (context) => const UnKnownScreen(),
          settings: settings,
        );
    }
  }
}
