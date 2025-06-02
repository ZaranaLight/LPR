import 'package:lpr_driver/lpr_driver.dart';

class TripCell extends StatelessWidget {
  const TripCell({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.ph),
      decoration: BoxDecoration(
        color: ColorRes.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ColorRes.borderColor),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {},
          child: Padding(
            padding: EdgeInsets.all(20.pw),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Main Title with status tag
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Dominion Day School", style: styleW700S20),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.pw,
                        vertical: 5.ph,
                      ),
                      decoration: BoxDecoration(
                        color: ColorRes.lightGray3,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        context.l10n?.upcoming ?? "",
                        style: styleW400S12.copyWith(color: ColorRes.darkGrey),
                      ),
                    ),
                  ],
                ),

                /// space
                20.ph.spaceVertical,

                /// Clock Icon & Time Text
                Row(
                  children: [
                    /// Clock Icon
                    SvgAsset(imagePath: AssetRes.clockIcon),

                    /// space
                    12.pw.spaceHorizontal,

                    Text(
                      "6:13 AM",
                      style: styleW500S14.copyWith(color: ColorRes.greyShade2),
                    ),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.pw),
                      child: Text(
                        "\u2022 ",
                        style: styleW400S12.copyWith(color: ColorRes.gray2),
                      ),
                    ),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.pw,
                        vertical: 2.ph,
                      ),
                      decoration: BoxDecoration(
                        color: ColorRes.lightBlue,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Text(
                        context.l10n?.am ?? "",
                        style: styleW400S12.copyWith(color: ColorRes.darkBlue),
                      ),
                    ),
                  ],
                ),

                /// space
                12.ph.spaceVertical,

                /// Peoples Icon & Text
                Row(
                  children: [
                    /// Clock Icon
                    SvgAsset(imagePath: AssetRes.peoplesIcon),

                    /// space
                    12.pw.spaceHorizontal,

                    Text(
                      "7 ${context.l10n?.students}",
                      style: styleW500S14.copyWith(color: ColorRes.greyShade2),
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
                      style: styleW500S14.copyWith(color: ColorRes.primary),
                    ),

                    /// space
                    12.pw.spaceHorizontal,

                    /// Clock Icon
                    SvgAsset(imagePath: AssetRes.viewIcon),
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
