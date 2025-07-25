import 'package:lpr_driver/lpr_driver.dart';

class TripHistoryDetailSummaryListWidget extends StatelessWidget {
  const TripHistoryDetailSummaryListWidget({
    super.key,
    required this.student,
    required this.stop,
  });

  final Student? student;
  final Stop? stop;

  @override
  Widget build(BuildContext context) {
    String finalStatus = getStudentTripStatus(stop, student?.studentId ?? 0);
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: Constants.horizontalPadding),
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
            padding: EdgeInsets.all( Constants.isTablet ? 10.pw : 16.pw),
            child: Column(
              spacing: Constants.isTablet ? 8.pw : 12.pw,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      student?.studentName ?? '',
                      style: styleW400S18.copyWith(color: ColorRes.black2),
                    ),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.pw,
                        vertical: 5.ph,
                      ),
                      decoration: BoxDecoration(
                        color: finalStatus.toStudentStatus().opacityColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        capitalizeEnum(finalStatus),
                        style: styleW400S12.copyWith(
                          color: finalStatus.toStudentStatus().color,
                        ),
                      ),
                    ),

                    // Container(
                    //   height: 28.pw,
                    //   decoration: BoxDecoration(
                    //     color: ColorRes.lightGreen2,
                    //     borderRadius: BorderRadius.circular(9999.pw),
                    //   ),
                    //   padding: EdgeInsets.symmetric(
                    //     vertical: 5.pw,
                    //     horizontal: 12.pw,
                    //   ),
                    //   child: Center(
                    //     child: Text(
                    //       stop?.stopStatus ?? '',
                    //       style: styleW400S14.copyWith(color: ColorRes.green),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),

                /// People Icon and Students Count
                Row(
                  spacing:Constants.isTablet?8.pw: 12.pw,
                  children: [
                    SvgAsset(imagePath: AssetRes.clockIcon, width: Constants.isTablet ? 8.pw : 14.pw),
                    Text(
                      (stop?.stopStatus == 'Planned' ? stop?.plannedTa : stop?.etaTime) ?? '--',
                      style: styleW400S14.copyWith(color: ColorRes.gray),
                    ),
                  ],
                ),

                /// People Icon and Students Count
                Row(
                  spacing: Constants.isTablet ? 8.pw : 12.pw,
                  children: [
                    SvgAsset(
                      imagePath: AssetRes.locationIcon,
                      width: Constants.isTablet ? 8.pw : 14.pw,
                      color: ColorRes.greyShade6,
                    ),
                    Expanded(
                      child: Text(
                        (student?.timeframe == 'am' ? student?.pickupAddress : student?.dropOffAddress) ?? '',
                        style: styleW400S14.copyWith(color: ColorRes.gray),
                      ),
                    ),
                    Text(
                      '\$${student?.totalPayableToDriver?.floorToDouble() ?? 0}',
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
