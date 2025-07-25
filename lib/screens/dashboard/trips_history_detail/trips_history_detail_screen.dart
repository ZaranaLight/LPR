import 'package:lpr_driver/lpr_driver.dart';

class TripsHistoryDetailScreen extends StatelessWidget {
  const TripsHistoryDetailScreen({super.key});

  static const routeName = "trips_history-detail";

  static Widget builder(BuildContext context) {
    final argsModel = context.args is TripDetailArgs ? context.args as TripDetailArgs : null;

    return BlocProvider<TripsHistoryDetailCubit>(
      create: (c) => TripsHistoryDetailCubit(argsModel),
      child: TripsHistoryDetailScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripsHistoryDetailCubit, TripsHistoryDetailState>(
      builder: (context, state) {
        final routeData = state.tripDetails?.routeData;
        return Scaffold(
          body: StackedLoader(
            loading: state.loader,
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
                      if (Constants.isTablet) 10.ph.spaceVertical,

                      /// App Bar Title
                      CommonAppbar(title: context.l10n?.tripDetails ?? ""),

                      /// Trip Detail Card
                      Padding(
                        padding: EdgeInsets.only(
                          right: Constants.horizontalPadding,
                          left: Constants.horizontalPadding,
                          bottom: 20.ph,
                          top: 5.ph,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// School Name
                            Text(
                              routeData?.driverName ?? '',
                              style: styleW400S20.copyWith(color: ColorRes.black2),
                            ),

                            /// Space
                            16.ph.spaceVertical,

                            ///Calendar and Date
                            Row(
                              spacing: Constants.isTablet ? 8.pw : 12.pw,
                              children: [
                                AssetsImg(
                                  imagePath: AssetRes.calenderImg,
                                  width: Constants.isTablet ? 8.pw : 12.pw,
                                ),
                                Text(
                                  routeData?.tripDate?.toMmmDdYyyy ?? '',
                                  style: styleW400S16.copyWith(color: ColorRes.gray),
                                ),
                              ],
                            ),

                            /// Space
                            10.ph.spaceVertical,

                            ///Clock and Time
                            Row(
                              spacing: Constants.isTablet ? 8.pw : 12.pw,
                              children: [
                                SvgAsset(
                                  imagePath: AssetRes.clockIcon,
                                  width: Constants.isTablet ? 8.pw : 14.pw,
                                ),

                                Text(
                                  state.loader ? ' - ' :
                                  '${state.stopsList.first.stopStatus == 'Planned' ? state.stopsList.first.plannedTa ?? '' : state.stopsList.first.etaTime ?? ''} - ${state.stopsList.last.stopStatus == 'Planned' ? state.stopsList.last.plannedTa ?? '' : state.stopsList.last.etaTime ?? ''}',
                                  style: styleW400S16.copyWith(color: ColorRes.gray),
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
                                    routeData?.timeframe?.toUpperCase() ?? '',
                                    style: styleW400S12.copyWith(
                                      color: ColorRes.darkBlue,
                                      height: 0,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            /// Space
                            10.ph.spaceVertical,

                            /// People Icon and Students Count
                            Row(
                              spacing: Constants.isTablet ? 8.pw : 12.pw,
                              children: [
                                SvgAsset(
                                  imagePath: AssetRes.peoplesIcon,
                                  width: Constants.isTablet ? 8.pw : 14.pw,
                                ),
                                Text(
                                  '${routeData?.studentsCount} ${context.l10n?.students}',
                                  style: styleW400S16.copyWith(color: ColorRes.gray),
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
                    padding: EdgeInsets.only(
                      bottom: Constants.safeAreaPadding.bottom + 15.pw,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Space
                        24.ph.spaceVertical,

                        /// Trip Summary Card
                        Container(
                          width: double.infinity,
                          margin: EdgeInsets.symmetric(
                            horizontal: Constants.horizontalPadding,
                          ),
                          padding: EdgeInsets.all(Constants.isTablet ? 10.pw : 16.pw),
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
                                style: styleW400S18.copyWith(color: ColorRes.black2),
                              ),

                              /// Space
                              Constants.isTablet ? 10.pw.spaceVertical : 20.pw.spaceVertical,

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
                                      value: routeData?.successCount?.toString() ?? '0',
                                      valueColor: ColorRes.green,
                                    ),
                                    _tripSummeryColumn(
                                      title: context.l10n?.noShow ?? "",
                                      value: routeData?.noShowCount?.toString() ?? '0',
                                      valueColor: ColorRes.red4,
                                    ),
                                    _tripSummeryColumn(
                                      title: context.l10n?.grossTotal ?? "",
                                      value: "\$${(routeData?.students ?? []).map((e) => e.totalPayableToDriver).reduce((a, b) => a! + b!)?.floorToDouble()}",
                                      valueColor: ColorRes.primary2,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// Space
                        24.ph.spaceVertical,

                        /// Students Title
                        state.loader ? const SizedBox() : Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: Constants.horizontalPadding,
                          ),
                          child: Text(
                            context.l10n?.students ?? "",
                            style: styleW400S16.copyWith(color: ColorRes.gray),
                          ),
                        ),

                        /// Space
                        Constants.isTablet ? 10.pw.spaceVertical : 12.pw.spaceVertical,

                        /// Students List
                        state.loader ? const SizedBox() : CustomListView(
                          itemCount: (routeData?.students ?? []).length,
                          separatorBuilder: (context, index) {
                            return Container(
                              width: double.infinity,
                              margin: EdgeInsets.only(
                                bottom: Constants.isTablet ? 12.pw : 16.pw,
                              ),
                            );
                          },
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final studentData = routeData?.students![index];
                            final studentStop = state.stopsList.firstWhereOrNull((stop) {
                              return stop.stopType != 'Dropoff' && stop.studentsList?.indexWhere((student) => student.studentId == studentData?.studentId) != -1;
                            });
                            return TripHistoryDetailSummaryListWidget(
                              student: studentData,
                              stop: studentStop,
                            );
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
      },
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
          Text(title, style: styleW400S12.copyWith(color: ColorRes.gray)),
          Text(
            value,
            style: styleW400S24.copyWith(color: valueColor ?? ColorRes.black2),
          ),
        ],
      ),
    );
  }
}
