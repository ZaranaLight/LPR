import 'package:lpr_driver/lpr_driver.dart';

class UnKnownScreen extends StatelessWidget {
  static const String routeName = "/pageNotFound";

  const UnKnownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: Center(
        child: Text(context.l10n?.pageNotFound ?? "", style: styleW700S22),
      ),
    );
  }
}
