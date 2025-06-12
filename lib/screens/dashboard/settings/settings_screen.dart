import 'dart:math' as math;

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
        padding: EdgeInsets.symmetric(vertical: Constants.safeAreaPadding.top),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Vertical space
            9.ph.spaceVertical,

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
            Constants.isTablet ? 12.ph.spaceVertical : 20.ph.spaceVertical,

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
              padding: EdgeInsets.all(Constants.isTablet ? 12.pw : 24.pw),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: ColorRes.greyShade7,
                      borderRadius: BorderRadius.circular(50.pw),
                    ),
                    padding: EdgeInsets.all(12.pw),
                    child: AssetsImg(
                      imagePath: AssetRes.maskUserImg,
                      width: Constants.isTablet ? 16.pw : 32.pw,
                    ),
                  ),

                  ///Space between icon and text
                  Constants.isTablet
                      ? 10.pw.spaceHorizontal
                      : 16.pw.spaceHorizontal,

                  /// User Name and Role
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
                        10.ph.spaceVertical,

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
            Constants.isTablet ? 6.ph.spaceVertical : 16.ph.spaceVertical,

            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Constants.horizontalPadding,
                vertical: 9.ph,
              ),
              child: Text(
                context.l10n?.accountSetting ?? "",
                style: styleW400S14.copyWith(color: ColorRes.gray),
              ),
            ),
            _TabWidget(
              onTap: () {
                context.navigator.pushNamed(ChangePasswordScreen.routeName);
              },
              title: context.l10n?.changePassword ?? "",
              leadImg: AssetRes.lockImg,
            ),

            /// Vertical space
            Constants.isTablet ? 8.ph.spaceVertical : 16.ph.spaceVertical,


            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Constants.horizontalPadding,
                vertical: 9.ph,
              ),
              child: Text(
                context.l10n?.legal ?? "",
                style: styleW400S14.copyWith(color: ColorRes.gray),
              ),
            ),

            _TabWidget(
              onTap: () {
                context.navigator.pushNamed(PrivacyPolicyScreen.routeName);
              },
              title: context.l10n?.privacyPolicy ?? "",
              leadImg: AssetRes.privacyImg,
            ),
            _TabWidget(
              onTap: () {
                context.navigator.pushNamed(TermsOfUseScreen.routeName);
              },
              title: context.l10n?.termsOfUse ?? "",
              leadImg: AssetRes.termsImg,
            ),

            ///Space
            32.ph.spaceVertical,

            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Constants.horizontalPadding,
              ),
              child: ColorButton(
                title: context.l10n?.logout,
                bgColor: ColorRes.lightRed2,
                textColor: ColorRes.red3,
                prefixImg: AssetRes.logoutImg,
                onTap: () {
                  context.read<SettingsCubit>().onLogoutTap(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabWidget extends StatelessWidget {
  final String? leadImg;
  final String? title;
  final VoidCallback onTap;

  const _TabWidget({this.leadImg, this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Constants.horizontalPadding,
              vertical: Constants.isTablet ? 8.pw : 12.pw,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 4.pw),

                  child: AssetsImg(
                    imagePath: leadImg ?? "",
                    width: Constants.isTablet ? 10.pw : 16.pw,
                  ),
                ),

                /// Space between icon and text
                16.pw.spaceHorizontal,

                ///Title
                Expanded(
                  child: Text(
                    title ?? "",
                    style: styleW400S16.copyWith(color: ColorRes.black2),
                  ),
                ),
                Transform.rotate(
                  angle: 180 * math.pi / 180,
                  child: SvgAsset(
                    imagePath: AssetRes.backIcon,
                    color: ColorRes.gray,
                    width: Constants.isTablet ? 4.pw : 8.pw,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
