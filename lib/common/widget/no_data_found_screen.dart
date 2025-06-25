import 'package:lpr_driver/lpr_driver.dart';

class NoDataFoundScreen extends StatelessWidget {
  const NoDataFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgAsset(imagePath: AssetRes.noDataFoundIcon, height: 220.ph),
            Text(
              context.l10n?.dataNotFound ?? "No Data Found",
              style: styleW700S22,
              textAlign: TextAlign.center,
            ),
            40.ph.spaceVertical,
          ],
        ),
      ),
    );
  }
}
