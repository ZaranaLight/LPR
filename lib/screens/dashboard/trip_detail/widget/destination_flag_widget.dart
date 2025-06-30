import 'package:lpr_driver/lpr_driver.dart';

class DestinationFlagWidget extends StatelessWidget {

  final Students students;

  const DestinationFlagWidget({
    super.key,
    required this.students,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (students.timeframe == TripLoadType.pm.name)
          Positioned(
            left: Constants.isTablet ? 21.pw : 37.pw,
            top: 10.ph,
            child: VerticalDashedLine(
              height: 110.ph,
              color: ColorRes.greyShade8,
            ),
          ),
        Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                bottom: students.timeframe == TripLoadType.am.name ? 0 : 0.pw,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 25.pw, right: 15.pw),
                    padding: EdgeInsets.all(8),
                    width: Constants.isTablet ? 14.pw : 28.pw,
                    height: Constants.isTablet ? 14.pw : 28.pw,
                    decoration: BoxDecoration(
                      color: ColorRes.black2,
                      borderRadius: BorderRadius.circular(9999.pw),
                    ),
                    child: SvgAsset(imagePath: AssetRes.finalDestinationIcon),
                  ),
                  Expanded(
                    flex: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                students.institutionName ?? "",
                                style: styleW500S20.copyWith(
                                  color: ColorRes.black2,
                                ),
                              ),
                            ),

                            8.pw.spaceHorizontal,

                            /// Space
                            Container(
                              height: Constants.horizontalPadding,
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.pw,
                                vertical: 3.pw,
                              ),
                              margin: EdgeInsets.only(right: 20.pw),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(9999.pw),
                                color: ColorRes.lightPrimaryColor,
                              ),
                              child: Center(
                                child: Text(
                                  context.l10n?.dropOff ?? "",
                                  style: styleW400S14.copyWith(
                                    color: ColorRes.primary2,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        /// Space
                        17.ph.spaceVertical,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    bottom: 2.0,
                                    right: 8.pw,
                                  ),
                                  child: AssetsImg(
                                    imagePath: AssetRes.finalFlagImg,
                                    width: Constants.isTablet ? 10.pw : 16.pw,
                                  ),
                                ),
                                Text(
                                  students.timeframe == TripLoadType.am.name
                                      ? context.l10n?.finalDestination ?? ""
                                      : context.l10n?.startDestination ?? "",
                                  style: styleW400S14.copyWith(
                                    color: ColorRes.greyShade6,
                                    height: 0,
                                  ),
                                ),
                              ],
                            ),

                            Container(
                              margin: EdgeInsets.only(right: 20.pw),
                              child: Text(
                                students.timeframe == TripLoadType.am.name
                                    ? students.pickupTime?.toAmPmTime() ?? ""
                                    : students.dropoffTime?.toAmPmTime() ?? "",
                                style: styleW400S14.copyWith(
                                  color: ColorRes.greyShade6,
                                ),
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
            Container(
              color: ColorRes.primary2,

              margin: EdgeInsets.only(
                left: 70,
                right: Constants.horizontalPadding,
                top: 15.ph,
                bottom: 15.ph,
              ),

              child: Divider(color: ColorRes.borderColor, height: 0),
            ),
          ],
        ),
      ],
    );
  }
}
