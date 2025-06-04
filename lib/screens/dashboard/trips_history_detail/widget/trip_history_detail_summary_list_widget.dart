import 'package:lpr_driver/lpr_driver.dart';

class TripHistoryDetailSummaryListWidget extends StatelessWidget {
  const TripHistoryDetailSummaryListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 24.pw),
      decoration: BoxDecoration(
        border: Border.all(width: 0.5, color: ColorRes.borderColor),
        color: ColorRes.white,
        borderRadius: BorderRadius.circular(12.pw),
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
          onTap: () {},
          borderRadius: BorderRadius.circular(12.pw),
          child: Padding(
            padding: EdgeInsets.all(16.pw),
            child: Column(
              spacing: 12.pw,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Sarah Johnson",
                      style: styleW400S16.copyWith(
                        color: ColorRes.black2,
                        fontSize: 18.pw,
                      ),
                    ),

                    Container(
                      height: 28.pw,
                      decoration: BoxDecoration(
                        color: ColorRes.lightGreen2,
                        borderRadius: BorderRadius.circular(9999.pw),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 5.pw,
                        horizontal: 12.pw,
                      ),
                      child: Center(
                        child: Text(
                          context.l10n?.success ?? "",
                          style: styleW400S14.copyWith(color: ColorRes.green),
                        ),
                      ),
                    ),
                  ],
                ),

                /// People Icon and Students Count
                Row(
                  spacing: 12.pw,
                  children: [
                    SvgAsset(imagePath: AssetRes.clockIcon, width: 14.pw),
                    Text(
                      '7:35 AM',
                      style: styleW400S14.copyWith(color: ColorRes.gray),
                    ),
                  ],
                ),

                /// People Icon and Students Count
                Row(
                  spacing: 12.pw,
                  children: [
                    SvgAsset(
                      imagePath: AssetRes.locationIcon,
                      width: 14.pw,
                      color: ColorRes.greyShade6,
                    ),
                    Expanded(
                      child: Text(
                        '123 Park Ave, NY',
                        style: styleW400S14.copyWith(color: ColorRes.gray),
                      ),
                    ),
                    Text(
                      '\$12',
                      style: styleW400S14.copyWith(color: ColorRes.primary2),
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
