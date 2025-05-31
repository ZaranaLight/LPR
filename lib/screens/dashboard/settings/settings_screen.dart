import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/settings/cubit/settings_cubit.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const routeName = "settings";

  static Widget builder(BuildContext context) {
    return BlocProvider<SettingsCubit>(
      create: (c) => SettingsCubit(),
      child: SettingsScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
