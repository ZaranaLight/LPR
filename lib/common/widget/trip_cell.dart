import 'package:lpr_driver/lpr_driver.dart';

class TripCell extends StatelessWidget {
  final Routes? routesItem;
  final VoidCallback? onTap;

  const TripCell({super.key, this.onTap, this.routesItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: Constants.isTablet ? 5.pw : 8.pw),
      decoration: BoxDecoration(
        color: ColorRes.white,
        borderRadius: BorderRadius.circular(12.pw),
        border: Border.all(color: ColorRes.borderColor, width: 0.5),
        boxShadow: [
          BoxShadow(
            color: ColorRes.black.withValues(alpha: 0.05),
            offset: Offset(0, 1),
            blurRadius: 2,
            spreadRadius: 0, // spread = 0
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12.pw),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(Constants.isTablet ? 10.pw : 16.pw),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Main Title with status tag
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    /// School Name
                    Expanded(
                      child: Text(
                        routesItem?.driverName ?? "",
                        style: styleW700S20.copyWith(color: ColorRes.black2),
                      ),
                    ),

                    ///Status Tag
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.pw,
                        vertical: 5.ph,
                      ),
                      decoration: BoxDecoration(
                        color: routesItem?.tripStatus
                            ?.toLowerCase()
                            .toTripStatus()
                            .opacityColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        capitalizeEnum(routesItem?.tripStatus),
                        style: styleW400S12.copyWith(
                          color: routesItem?.tripStatus
                              ?.toLowerCase()
                              .toTripStatus()
                              .color,
                        ),
                      ),
                    ),
                  ],
                ),

                /// space
                Constants.isTablet ? 8.ph.spaceVertical : 16.ph.spaceVertical,

                /// Clock Icon & Time Text
                Row(
                  children: [
                    /// Clock Icon
                    SvgAsset(
                      imagePath: AssetRes.clockIcon,
                      height: Constants.isTablet ? 10.pw : 14.pw,
                    ),

                    /// space
                    Constants.isTablet
                        ? 8.pw.spaceHorizontal
                        : 12.pw.spaceHorizontal,

                    /// Time Text
                    Text(
                      routesItem?.driverStartTime.toString() ?? "",
                      style: styleW400S16.copyWith(
                        color: ColorRes.gray,
                        height: 0,
                      ),
                    ),

                    ///Space
                    Constants.isTablet
                        ? 8.pw.spaceHorizontal
                        : 12.pw.spaceHorizontal,

                    /// Dot Icon
                    Container(
                      width: Constants.isTablet ? 3.pw : 5.pw,
                      height: Constants.isTablet ? 3.pw : 5.pw,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.pw),
                        color: ColorRes.gray,
                      ),
                    ),

                    ///Space
                    Constants.isTablet
                        ? 8.pw.spaceHorizontal
                        : 12.pw.spaceHorizontal,

                    /// AM Text
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.pw,
                        vertical: 2.pw,
                      ),
                      decoration: BoxDecoration(
                        color: ColorRes.lightBlue,
                        borderRadius: BorderRadius.circular(50.pw),
                      ),
                      child: Text(
                        routesItem?.timeframe?.toUpperCase() ?? "",
                        style: styleW400S12.copyWith(
                          color: ColorRes.darkBlue,
                          height: 0,
                        ),
                      ),
                    ),
                  ],
                ),

                /// space
                Constants.isTablet ? 10.ph.spaceVertical : 15.ph.spaceVertical,

                /// Peoples Icon & Text
                Row(
                  children: [
                    /// Clock Icon
                    SvgAsset(
                      imagePath: AssetRes.peoplesIcon,
                      width: Constants.isTablet ? 8.pw : 17.pw,
                    ),

                    /// space
                    Constants.isTablet
                        ? 8.pw.spaceHorizontal
                        : 12.pw.spaceHorizontal,

                    /// Students Text
                    Text(
                      "${routesItem?.students?.length} ${context.l10n?.students}",
                      style: styleW400S16.copyWith(
                        color: ColorRes.greyShade2,
                        height: 0,
                      ),
                    ),
                  ],
                ),

                /// space
                12.ph.spaceVertical,

                /// View Text with icon
                Row(
                  children: [
                    /// View Text
                    Text(
                      context.l10n?.view ?? "",
                      style: styleW500S12.copyWith(color: ColorRes.primary2),
                    ),

                    /// space
                    Constants.isTablet
                        ? 6.pw.spaceHorizontal
                        : 8.pw.spaceHorizontal,

                    /// Clock Icon
                    SvgAsset(
                      imagePath: AssetRes.viewIcon,
                      color: ColorRes.primary2,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
