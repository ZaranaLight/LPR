import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/trip_detail/widget/destination_flag_widget.dart';

class TripDetailBottomSheetWidget extends StatelessWidget {
  final int index;
  final VoidCallback onTapPickUp;
  final Students? student;
  final int? totalStudents;

  const TripDetailBottomSheetWidget({
    super.key,
    required this.index,
    required this.onTapPickUp,
    this.student,
    this.totalStudents,
  });

  @override
  Widget build(BuildContext context) {
    final double contentCellHeight = 16.pw;
    return Stack(
      children: [
        ///Dashed Line

        ///Dashed Line For AM
        if (student?.timeframe == TripLoadType.am.name)
          Positioned(
            left: Constants.isTablet ? 21.pw : 37.pw,
            top: index == 0 ? 6.pw : 0,
            child: VerticalDashedLine(
              height: (20 * contentCellHeight) - 10,
              color: ColorRes.greyShade8,
            ),
          ),

        ///Dashed Line For PM
        if (student?.timeframe == TripLoadType.pm.name &&
            index != totalStudents! - 1)
          Positioned(
            left: Constants.isTablet ? 21.pw : 37.pw,
            top: index == 0 ? 6.pw : 0,
            child: VerticalDashedLine(
              height: (20 * contentCellHeight) - 10,
              color: ColorRes.greyShade8,
            ),
          ),

        /// Content Cell
        Material(
          color: Colors.transparent,
          child: Column(
            children: [
              InkWell(
                onTap: onTapPickUp,
                child: Container(
                  padding: EdgeInsets.only(left: Constants.horizontalPadding),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ///Circle Number
                      Container(
                        margin: EdgeInsets.symmetric(vertical: 1.pw),
                        width: Constants.isTablet ? 14.pw : 28.pw,
                        height: Constants.isTablet ? 14.pw : 28.pw,
                        decoration: BoxDecoration(
                          color: /*index + 1 == totalStudents
                              ? ColorRes.black2
                              :*/
                              ColorRes.primary2,
                          borderRadius: BorderRadius.circular(9999.pw),
                        ),
                        child: Center(
                          child: Text(
                            (index + 1).toString(),
                            style: styleW400S16.copyWith(color: ColorRes.white),
                          ),
                        ),
                      ),

                      /// Space
                      Constants.isTablet
                          ? 11.pw.spaceHorizontal
                          : 16.pw.spaceHorizontal,

                      /// Trip Details
                      StudentTripDetailCell(student: student),

                      /// Space
                      20.pw.spaceHorizontal,
                    ],
                  ),
                ),
              ),

              /// Divider
              Container(
                color: ColorRes.primary2,

                margin: EdgeInsets.only(
                  left: 80,
                  right: Constants.horizontalPadding,
                ),

                child: Divider(color: ColorRes.borderColor, height: 0),
              ),

              ///Space
              20.ph.spaceVertical,
            ],
          ),
        ),
      ],
    );
  }
}

class StudentTripDetailCell extends StatelessWidget {
  final Students? student;

  const StudentTripDetailCell({super.key, this.student});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(top: 5.pw),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    student?.studentName ?? "",
                    style: styleW500S20.copyWith(color: ColorRes.black2),
                  ),
                ),

                /// Space
                8.pw.spaceHorizontal,

                Container(
                  height: Constants.horizontalPadding,
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.pw,
                    vertical: 3.pw,
                  ),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9999.pw),
                    color: ColorRes.lightPrimaryColor,
                  ),
                  child: Center(
                    child: Text(
                      student?.timeframe == "am"
                          ? context.l10n?.pickup ?? ""
                          : context.l10n?.dropOff ?? "",
                      style: styleW400S14.copyWith(color: ColorRes.primary2),
                    ),
                  ),
                ),
              ],
            ),

            ///Space
            Constants.isTablet ? 7.pw.spaceVertical : 18.pw.spaceVertical,

            /// Address
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 2.0),
                  child: SvgAsset(
                    imagePath: AssetRes.tripActiveIcon,
                    width: Constants.isTablet ? 10.pw : 16.pw,
                  ),
                ),

                /// Space
                8.pw.spaceHorizontal,
                Expanded(
                  child: Text(
                    student?.timeframe == "am"
                        ? student?.pickupAddress ?? ""
                        : student?.dropoffAddress ?? "",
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
                  student?.timeframe == "am"
                      ? student?.pickupTime?.toAmPmTime() ?? ""
                      : student?.dropoffTime?.toAmPmTime() ?? "",
                  style: styleW400S14.copyWith(color: ColorRes.greyShade6),
                ),
              ],
            ),

            ///Space
            Constants.isTablet ? 7.pw.spaceVertical : 16.pw.spaceVertical,
          ],
        ),
      ),
    );
  }
}
