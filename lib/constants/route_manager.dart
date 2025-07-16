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

      /// Trip Detail Screen
      case TripDetailScreen.routeName:
        return MaterialPageRoute(
          builder: TripDetailScreen.builder,
          settings: settings,
        );

      // /// Tracking Screen
      // case TrackingScreen.routeName:
      //   return MaterialPageRoute(
      //     builder: TrackingScreen.builder,
      //     settings: settings,
      //   );

      ///Settings Screen
      case SettingsScreen.routeName:
        return MaterialPageRoute(
          builder: SettingsScreen.builder,
          settings: settings,
        );

      /// Trip Tracking Screen
      case TripTrackingScreen.routeName:
        return MaterialPageRoute(
          builder: TripTrackingScreen.builder,
          settings: settings,
        );

      /// Schedule Screen
      case ScheduleScreen.routeName:
        return MaterialPageRoute(
          builder: ScheduleScreen.builder,
          settings: settings,
        );

      /// Schedule Screen
      case TripHistoryScreen.routeName:
        return MaterialPageRoute(
          builder: TripHistoryScreen.builder,
          settings: settings,
        );

      /// Verify Email Screen
      case VerifyEmailScreen.routeName:
        return MaterialPageRoute(
          builder: VerifyEmailScreen.builder,
          settings: settings,
        );

      /// OTP Verify Screen
      case OtpVerifyScreen.routeName:
        return MaterialPageRoute(
          builder: OtpVerifyScreen.builder,
          settings: settings,
        );

      /// Change Password Screen
      case ChangePasswordScreen.routeName:
        return MaterialPageRoute(
          builder: ChangePasswordScreen.builder,
          settings: settings,
        );

      /// Privacy Policy Screen
      case PrivacyPolicyScreen.routeName:
        return MaterialPageRoute(
          builder: PrivacyPolicyScreen.builder,
          settings: settings,
        );

      /// Terms Of Use Screen
      case TermsOfUseScreen.routeName:
        return MaterialPageRoute(
          builder: TermsOfUseScreen.builder,
          settings: settings,
        );

      /// Trips History Detail Screen
      case TripsHistoryDetailScreen.routeName:
        return MaterialPageRoute(
          builder: TripsHistoryDetailScreen.builder,
          settings: settings,
        );

      ///Notification Screen
      case NotificationScreen.routeName:
        return MaterialPageRoute(
          builder: NotificationScreen.builder,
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
