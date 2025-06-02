import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/auth/new_password/new_password_screen.dart';
import 'package:lpr_driver/screens/auth/recover_key/recover_key_screen.dart';
import 'package:lpr_driver/screens/dashboard/dashboard/dashboard_screen.dart';
import 'package:lpr_driver/screens/dashboard/schedule/schedule_screen.dart';
import 'package:lpr_driver/screens/dashboard/settings/settings_screen.dart';
import 'package:lpr_driver/screens/dashboard/trips/trips_screen.dart';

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

      /// Recover Key Screen
      case RecoverKeyScreen.routeName:
        return MaterialPageRoute(
          builder: RecoverKeyScreen.builder,
          settings: settings,
        );

      /// New Password Screen
      case NewPasswordScreen.routeName:
        return MaterialPageRoute(
          builder: NewPasswordScreen.builder,
          settings: settings,
        );

      /// Dashboard
      case DashboardScreen.routeName:
        return MaterialPageRoute(
          builder: DashboardScreen.builder,
          settings: settings,
        );

      /// Trips Screen
      case TripsScreen.routeName:
        return MaterialPageRoute(
          builder: TripsScreen.builder,
          settings: settings,
        );

      ///Settings Screen
      case SettingsScreen.routeName:
        return MaterialPageRoute(
          builder: SettingsScreen.builder,
          settings: settings,
        );

      /// Recover Key Screen
      case RecoverKeyScreen.routeName:
        return MaterialPageRoute(
          builder: RecoverKeyScreen.builder,
          settings: settings,
        );

      /// New Password Screen
      case NewPasswordScreen.routeName:
        return MaterialPageRoute(
          builder: NewPasswordScreen.builder,
          settings: settings,
        );

      /// Dashboard
      case DashboardScreen.routeName:
        return MaterialPageRoute(
          builder: DashboardScreen.builder,
          settings: settings,
        );

      /// Trips Screen
      case TripsScreen.routeName:
        return MaterialPageRoute(
          builder: TripsScreen.builder,
          settings: settings,
        );

      ///Settings Screen
      case SettingsScreen.routeName:
        return MaterialPageRoute(
          builder: SettingsScreen.builder,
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
