import 'package:lpr_driver/lpr_driver.dart';

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  try {
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    await PrefService.init();

    if (!PrefService.getBool(PrefKeys.isOnBoarding)) {
      await loadImages();
    }
  } catch (e) {
    debugPrint(e.toString());
  }
  runApp(const AppView());
}

Future<void> loadImages() async {
  try {
    await Future.wait([loadAssetImage(AssetRes.onboardingImg)]);
    await Future.wait([loadAssetImage(AssetRes.artworkImg)]);
  } catch (e) {
    debugPrint(e.toString());
  }
}
