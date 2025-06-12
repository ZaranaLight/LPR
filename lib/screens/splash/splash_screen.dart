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
        child: AssetsImg(imagePath: AssetRes.appLogo, width: 218.pw),
      ),
    );
  }

  void navigateScreen(BuildContext context) {
    if (_splashInit) return;
    _splashInit = true;
    bool token = PrefService.getBool(PrefKeys.isLogin);
    
    Timer(1000.milliseconds, () {
      if (token) {
        context.navigator.pushReplacementNamed(DashboardScreen.routeName);
      } else {
        // context.navigator.pushReplacementNamed(OnboardingScreen.routeName);
        context.navigator.pushReplacementNamed(DashboardScreen.routeName);

      }
    });
  }
}
