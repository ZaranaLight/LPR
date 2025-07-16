import 'package:firebase_core/firebase_core.dart';
import 'package:lpr_driver/firebase_options.dart';
import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/services/notification_service.dart';

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  try {
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    await PrefService.init();
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    await NotificationsService.init();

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
