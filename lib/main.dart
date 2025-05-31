import 'package:lpr_driver/lpr_driver.dart';

Future<void> main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    await PrefService.init();
  } catch (e) {
    debugPrint(e.toString());
  }
  runApp(const AppView());
}
