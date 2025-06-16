import 'package:lpr_driver/lpr_driver.dart';

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(
            right: Constants.horizontalPadding,
            left: Constants.horizontalPadding,
            bottom: Constants.safeAreaPadding.bottom,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Dominion Day School",
                    style: styleW700S24.copyWith(color: ColorRes.black2),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.pw,
                      vertical: 6.ph,
                    ),
                    decoration: BoxDecoration(
                      color: ColorRes.primary,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      context.l10n?.pmTrip ?? "",
                      style: styleW400S14.copyWith(color: ColorRes.white),
                    ),
                  ),
                ],
              ),

              /// space
              22.ph.spaceVertical,

              /// Next Stop Container
              Container(
                padding: EdgeInsets.all(16.pw),
                decoration: BoxDecoration(
                  color: ColorRes.white,
                  borderRadius: BorderRadius.circular(16.pw),
                  border: Border.all(color: ColorRes.borderColor, width: 0.5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n?.nextStop ?? "",
                      style: styleW400S20.copyWith(
                        color: ColorRes.primary,
                        height: 0,
                      ),
                    ),

                    /// space
                    14.ph.spaceVertical,

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Theresa Webb",
                          style: styleW600S16.copyWith(
                            color: ColorRes.black2,
                            height: 0,
                          ),
                        ),

                        Text(
                          "ETA: 5 mins",
                          style: styleW400S16.copyWith(
                            color: ColorRes.gray,
                            height: 0,
                          ),
                        ),
                      ],
                    ),

                    ///Space
                    14.ph.spaceVertical,

                    ///Address
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Address Text
                        Expanded(
                          child: Text(
                            "123 Oak Street, Springfiel",
                            style: styleW400S16.copyWith(
                              color: ColorRes.gray,
                              height: 0,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        /// space
                        8.pw.spaceHorizontal,

                        /// Road Icon
                        SvgAsset(
                          imagePath: AssetRes.roadIcon,
                          width: Constants.isTablet ? 8.pw : 14.pw,
                        ),

                        /// space
                        Constants.isTablet
                            ? 4.pw.spaceHorizontal
                            : 8.pw.spaceHorizontal,

                        Text(
                          "2 miles",
                          style: styleW400S16.copyWith(
                            color: ColorRes.greyShade2,
                            height: 0,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        WaitingTimeListview(),

        /// space
        20.ph.spaceVertical,

        Container(
          margin: EdgeInsets.symmetric(horizontal: Constants.horizontalPadding),
          child: Divider(color: ColorRes.borderColor),
        ),
      ],
    );
  }
}
