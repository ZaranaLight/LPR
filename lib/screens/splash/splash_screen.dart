import 'package:lpr_driver/lpr_driver.dart';

bool _splashInit = false;

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  static const routeName = '/';

  static Widget builder(BuildContext context) {
    return SplashScreen();
  }

  @override
  Widget build(BuildContext context) {
    navigateScreen(context);
    return Scaffold(
      backgroundColor: ColorRes.primary,
      body: Center(
        child: AssetsImg(imagePath: AssetRes.splashLogo, width: 218.pw),
      ),
    );
  }

  void navigateScreen(BuildContext context) {
    if (_splashInit) return;
    _splashInit = true;
    bool isOnBoarding = PrefService.getBool(PrefKeys.isOnBoarding);
    String token = PrefService.getString(PrefKeys.tokens);
    Timer(1000.milliseconds, () {
      if (isOnBoarding) {
        if (token.trim().isNotEmpty) {
        // if (kDebugMode || token.trim().isNotEmpty) {
          context.navigator.pushReplacementNamed(DashboardScreen.routeName);
        } else {
          context.navigator.pushReplacementNamed(LoginScreen.routeName);
        }
      } else {
        context.navigator.pushReplacementNamed(OnboardingScreen.routeName);
      }
      FlutterNativeSplash.remove();
    });
  }
}
