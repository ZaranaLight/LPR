import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:lpr_driver/lpr_driver.dart';

Future<void> main() async {
  try {
    WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
    // FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    await PrefService.init();
  } catch (e) {
    debugPrint(e.toString());
  }
  runApp(const AppView());
}
