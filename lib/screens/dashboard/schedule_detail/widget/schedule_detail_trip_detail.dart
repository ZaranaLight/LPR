import 'package:lpr_driver/lpr_driver.dart';

class ScheduleDetailTripDetail extends StatelessWidget {
  final int
  index; // Assuming index is defined somewhere, replace with actual index if needed
  final VoidCallback onTapPickUp;

  const ScheduleDetailTripDetail({
    super.key,
    required this.index,
    required this.onTapPickUp,
  });

  @override
  Widget build(BuildContext context) {
    final double contentCellHeight = 16.pw;
    return Stack(
      children: [
        ///Dashed Line
        Positioned(
          left: 37.pw,
          top: index == 0 ? 5 : 0,
          child: VerticalDashedLine(
            height: index + 1 == 10 ? 10 : (20 * contentCellHeight) - 10,
            color: ColorRes.greyShade8,
          ),
        ),
        /// Content Cell
        Container(
          padding: EdgeInsets.only(left: 25.pw),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ///Circle Number
              Container(
                margin: const EdgeInsets.symmetric(vertical: 1.0),
                child: Container(
                  width: 28.pw,
                  height: 28.pw,
                  decoration: BoxDecoration(
                    color: index + 1 == 10
                        ? ColorRes.black2
                        : ColorRes.primary2,
                    borderRadius: BorderRadius.circular(9999.pw),
                  ),
                  child: Center(
                    child: index + 1 == 10
                        ? SvgAsset(imagePath: AssetRes.finalDestinationIcon)
                        : Text(
                      (index + 1).toString(),
                      style: styleW400S16.copyWith(color: ColorRes.white),
                    ),
                  ),
                ),
              ),

              /// Space
              Constants.horizontalPadding.spaceHorizontal,

              /// Trip Details
              Expanded(
                child: Column(
                  children: [
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onTapPickUp,
                        borderRadius: BorderRadius.circular(5.pw),
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: 8.0,
                            top: 5.pw,
                            right: 8.pw,
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      "Ronald Richardsona",
                                      style: styleW500S20.copyWith(
                                        color: ColorRes.black2,
                                      ),
                                    ),
                                  ),

                                  /// Space
                                  8.pw.spaceHorizontal,

                                  Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: onTapPickUp,
                                      borderRadius: BorderRadius.circular(
                                        9999.pw,
                                      ),
                                      child: Container(
                                        height: 28.pw,

                                        padding: EdgeInsets.symmetric(
                                          horizontal: 12.pw,
                                          vertical: 5.pw,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            9999.pw,
                                          ),
                                          color: ColorRes.lightPrimaryColor,
                                        ),
                                        child: Center(
                                          child: Text(
                                            context.l10n?.pickup ?? "",
                                            style: styleW400S14.copyWith(
                                              color: ColorRes.primary2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              ///Space
                              18.pw.spaceVertical,

                              /// Address
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SvgAsset(
                                    imagePath: AssetRes.tripActiveIcon,
                                    width: 16.pw,
                                  ),

                                  /// Space
                                  8.pw.spaceHorizontal,
                                  Expanded(
                                    child: Text(
                                      "2.5 miles • 8 mins to next stop",
                                      style: styleW400S14.copyWith(
                                        color: ColorRes.greyShade6,
                                        height: 0,
                                      ),
                                    ),
                                  ),

                                  /// Space
                                  8.pw.spaceHorizontal,

                                  /// Time
                                  Text(
                                    "8:00 AM",
                                    style: styleW400S14.copyWith(
                                      color: ColorRes.greyShade6,
                                    ),
                                  ),
                                ],
                              ),

                              ///Space
                              16.pw.spaceVertical,
                            ],
                          ),
                        ),
                      ),
                    ),

                    /// Divider
                    Divider(color: ColorRes.borderColor, height: 0),

                    ///Space
                    20.pw.spaceVertical,
                  ],
                ),
              ),
              /// Space
              20.pw.spaceHorizontal,
            ],
          ),
        ),
      ],
    );
  }
}
