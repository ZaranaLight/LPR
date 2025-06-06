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
    bool isLogin = PrefService.getBool(PrefKeys.userData);
    Timer(1000.milliseconds, () {
      if (isLogin) {
        context.navigator.pushReplacementNamed(LoginScreen.routeName);
      } else {
        context.navigator.pushReplacementNamed(OnboardingScreen.routeName);
      }
    });
  }
}
