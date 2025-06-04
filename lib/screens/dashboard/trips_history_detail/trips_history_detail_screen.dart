import 'package:lpr_driver/lpr_driver.dart';

class TripsHistoryDetailScreen extends StatelessWidget {
  const TripsHistoryDetailScreen({super.key});

  static const routeName = "trips_history-detail";

  static Widget builder(BuildContext context) {
    return BlocProvider<TripsHistoryDetailCubit>(
      create: (c) => TripsHistoryDetailCubit(),
      child: TripsHistoryDetailScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(
          bottom: Constants.safeAreaPadding.bottom + 15.pw,
        ),
        child: Column(
          children: [
            /// App Bar Container
            Container(
              decoration: BoxDecoration(
                color: ColorRes.white,
                border: Border.all(color: ColorRes.borderColor),
                boxShadow: [
                  BoxShadow(
                    color: ColorRes.black.withValues(alpha: 0.05),
                    // Color with opacity
                    offset: Offset(0, 1),
                    // x = 0, y = 4
                    blurRadius: 2,
                    // blur = 10
                    spreadRadius: 0, // spread = 0
                  ),
                ],
              ),
              child: Column(
                children: [
                  /// Space
                  12.pw.spaceVertical,

                  /// App Bar Title
                  CommonAppbar(title: context.l10n?.tripDetails ?? ""),

                  /// Trip Detail Card
                  Padding(
                    padding: EdgeInsets.only(
                      right: 24.pw,
                      left: 24.pw,
                      bottom: 20.ph,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// School Name
                        Text(
                          "Dominion Day School",
                          style: styleW400S16.copyWith(
                            fontSize: 20.pw,
                            color: ColorRes.black2,
                          ),
                        ),

                        /// Space
                        16.pw.spaceVertical,

                        ///Calendar and Date
                        Row(
                          spacing: 12.pw,
                          children: [
                            AssetsImg(
                              imagePath: AssetRes.calenderImg,
                              width: 12.pw,
                            ),
                            Text(
                              'March 20, 2025',
                              style: styleW400S16.copyWith(
                                color: ColorRes.gray,
                              ),
                            ),
                          ],
                        ),

                        /// Space
                        12.pw.spaceVertical,

                        ///Clock and Time
                        Row(
                          spacing: 12.pw,
                          children: [
                            SvgAsset(
                              imagePath: AssetRes.clockIcon,
                              width: 14.pw,
                            ),

                            Text(
                              '7:30 AM - 9:00 AM',
                              style: styleW400S16.copyWith(
                                color: ColorRes.gray,
                              ),
                            ),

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

                        /// Space
                        12.pw.spaceVertical,

                        /// People Icon and Students Count
                        Row(
                          spacing: 12.pw,
                          children: [
                            SvgAsset(
                              imagePath: AssetRes.peoplesIcon,
                              width: 14.pw,
                            ),
                            Text(
                              '7 Students',
                              style: styleW400S16.copyWith(
                                color: ColorRes.gray,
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

            /// Students List
            Expanded(
              child: CustomSingleChildScroll(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Space
                    24.pw.spaceVertical,

                    /// Trip Summary Card
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 24.pw),
                      padding: EdgeInsets.all(16.pw),
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 0.5,
                          color: ColorRes.borderColor,
                        ),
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.l10n?.tripSummary ?? "",
                            style: styleW400S16.copyWith(
                              color: ColorRes.black2,
                              fontSize: 18.pw,
                            ),
                          ),

                          /// Space
                          20.pw.spaceVertical,

                          /// Total Stops
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.pw,
                              vertical: 11.ph,
                            ),
                            decoration: BoxDecoration(
                              color: ColorRes.scaffoldBGColor,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _tripSummeryColumn(
                                  title: context.l10n?.success ?? "",
                                  value: "16",
                                  valueColor: ColorRes.green,
                                ),
                                _tripSummeryColumn(
                                  title: context.l10n?.noShow ?? "",
                                  value: "55",
                                  valueColor: ColorRes.red4,
                                ),
                                _tripSummeryColumn(
                                  title: context.l10n?.grossTotal ?? "",
                                  value: "\$12",
                                  valueColor: ColorRes.primary2,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// Space
                    24.pw.spaceVertical,

                    /// Students Title
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: Constants.horizontalPadding,
                      ),
                      child: Text(
                        context.l10n?.students ?? "",
                        style: styleW400S16.copyWith(color: ColorRes.gray),
                      ),
                    ),

                    /// Space
                    12.pw.spaceVertical,

                    /// Students List
                    CustomListView(
                      itemCount: 15,

                      separatorBuilder: (context, index) {
                        return Container(
                          width: double.infinity,
                          margin: EdgeInsets.only(bottom: 16.pw),
                        );
                      },

                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return TripHistoryDetailSummaryListWidget();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
          
        ),
      ),
    );
  }

  Widget _tripSummeryColumn({
    required String title,
    required String value,
    Color? valueColor,
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: styleW400S14.copyWith(fontSize: 12.pw, color: ColorRes.gray),
          ),
          Text(
            value,
            style: styleW400S24.copyWith(
              fontSize: 20.pw,
              color: valueColor ?? ColorRes.black2,
            ),
          ),
        ],
      ),
    );
  }
}
