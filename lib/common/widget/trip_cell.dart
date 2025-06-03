import 'package:lpr_driver/lpr_driver.dart';

class TripCell extends StatelessWidget {
  final TripStatus? status;
  final VoidCallback? onTap;

  const TripCell({super.key, this.status = TripStatus.active, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.pw),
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
            padding: EdgeInsets.all(16.pw),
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
                        "Dominion Day School",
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
                        color: getTripStatusOpacityColor(
                          status ?? TripStatus.upcoming,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        capitalizeEnum(
                          status?.name ?? TripStatus.upcoming.name,
                        ),
                        style: styleW400S12.copyWith(
                          color: getTripStatusColor(
                            status ?? TripStatus.upcoming,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                /// space
                16.ph.spaceVertical,

                /// Clock Icon & Time Text
                Row(
                  children: [
                    /// Clock Icon
                    SvgAsset(imagePath: AssetRes.clockIcon, width: 14.pw),

                    /// space
                    12.pw.spaceHorizontal,

                    /// Time Text
                    Text(
                      "6:13 AM",
                      style: styleW400S16.copyWith(
                        color: ColorRes.gray,
                        height: 0,
                      ),
                    ),

                    ///Space
                    12.pw.spaceHorizontal,

                    /// Dot Icon
                    Container(
                      width: 5.pw,
                      height: 5.pw,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.pw),
                        color: ColorRes.gray,
                      ),
                    ),

                    ///Space
                    12.pw.spaceHorizontal,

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
                        context.l10n?.am ?? "",
                        style: styleW400S12.copyWith(
                          color: ColorRes.darkBlue,
                          height: 0,
                        ),
                      ),
                    ),
                  ],
                ),

                /// space
                15.ph.spaceVertical,

                /// Peoples Icon & Text
                Row(
                  children: [
                    /// Clock Icon
                    SvgAsset(imagePath: AssetRes.peoplesIcon),

                    /// space
                    12.pw.spaceHorizontal,

                    /// Students Text
                    Text(
                      "7 ${context.l10n?.students}",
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
                    8.pw.spaceHorizontal,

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
