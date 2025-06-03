import 'package:lpr_driver/lpr_driver.dart';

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
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: Constants.safeAreaPadding.top + 20.pw,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Custom AppBar
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Constants.horizontalPadding,
              ),
              child: Text(
                context.l10n?.settings ?? "",

                style: styleW700S24.copyWith(color: ColorRes.black2),
              ),
            ),

            /// Vertical space
            29.pw.spaceVertical,

            /// Settings List
            Container(
              decoration: BoxDecoration(
                color: ColorRes.white,
                border: Border(
                  bottom: BorderSide(
                    color: ColorRes.borderColor,
                    // Change this to your desired color
                    width: 1.0, // Adjust the thickness
                  ),
                ),
              ),
              padding: EdgeInsets.all(24.pw),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: ColorRes.borderColor,
                      borderRadius: BorderRadius.circular(50.pw),
                    ),
                    padding: EdgeInsets.all(6.pw),
                    child: AssetsImg(
                      imagePath: AssetRes.maskUserImg,
                      width: 32.pw,
                    ),
                  ),

                  ///Space between icon and text
                  16.pw.spaceHorizontal,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          'Leslie Alexander',
                          style: styleW600S24.copyWith(
                            color: ColorRes.black2,
                            height: 0,
                          ),
                        ),

                        ///Space between icon and text
                        16.pw.spaceVertical,

                        /// Driver Role
                        Text(
                          "Driver",
                          style: styleW400S16.copyWith(
                            color: ColorRes.gray,
                            height: 0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// Vertical space
            16.pw.spaceVertical,

            
          ],
        ),
      ),
    );
  }
}
