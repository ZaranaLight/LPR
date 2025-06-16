import 'package:lpr_driver/lpr_driver.dart';

Future<void> main() async {
  WidgetsBinding widgetsBinding =  WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  try {
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    await PrefService.init();
  } catch (e) {
    debugPrint(e.toString());
  }
  runApp(const AppView());
}
