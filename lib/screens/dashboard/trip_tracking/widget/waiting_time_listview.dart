import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/trip_tracking/widget/build_status_widget.dart';

class WaitingTimeListview extends StatelessWidget {
  final Routes routeData;

  const WaitingTimeListview({super.key, required this.routeData});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripTrackingCubit, TripTrackingState>(
      builder: (context, state) {
        List<Student> students = state.studentsList;

        if (routeData.timeframe == 'pm') {
          students = students.reversed.toList();
        }

        return Expanded(
          child: RawScrollbar(
            controller: context.read<TripTrackingCubit>().scrollController,
            thickness: Constants.isTablet ? 4.pw : 8.pw,
            trackColor: ColorRes.greyShade9,
            radius: Radius.circular(20.pw),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Constants.horizontalPadding,
              ),
              child: CustomListView(
                onRefresh: () => context.read<TripTrackingCubit>().getStudentStops(showLoader: true),
                controller: context.read<TripTrackingCubit>().scrollController,
                itemCount: students.length,
                separatorBuilder: (p0, p1) {
                  return Divider(color: ColorRes.borderColor, height: 1);
                },
                itemBuilder: (context, ind) {
                  final item = students[ind];
                  Stop? pickupStop;
                  Stop? dropOffStop;

                  if (routeData.timeframe == 'am') {
                    pickupStop = state.tripDetails?.routeData.stops?.firstWhereOrNull((stop) {
                      return stop.stopType != 'Dropoff' && stop.studentsList?.indexWhere((student) => student.studentId == item.studentId) != -1;
                    });

                    dropOffStop = state.tripDetails?.routeData.stops?.firstWhereOrNull((stop) {
                      return stop.stopType == 'Dropoff' && stop.studentsList?.indexWhere((student) => student.studentId == item.studentId) != -1;
                    });
                  } else {
                    pickupStop = state.tripDetails?.routeData.stops?.firstWhereOrNull((stop) {
                      return stop.stopType != 'Dropoff' && stop.studentsList?.indexWhere((student) => student.studentId == item.studentId) != -1;
                    });

                    dropOffStop = state.tripDetails?.routeData.stops?.firstWhereOrNull((stop) {
                      return stop.stopType == 'Dropoff' && stop.studentsList?.indexWhere((student) => student.studentId == item.studentId) != -1;
                    });
                  }

                  return Container(
                    padding: EdgeInsets.only(
                      top: 20.ph,
                      bottom: ind + 1 == students.length ? Constants.safeAreaPadding.bottom + 20.ph : 20.ph,
                    ),

                    child: Column(
                      children: [
                        /// Row for Name and Road Icon
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  /// Name Text
                                  Flexible(
                                    child: Text(
                                      item.studentName ?? '',
                                      style: styleW700S20.copyWith(
                                        color: ColorRes.black2,
                                        height: 0,
                                      ),
                                    ),
                                  ),

                                  /// space
                                  8.pw.spaceHorizontal,

                                  /// Exclamation mark icon
                                  InkWell(
                                    onTap: () {
                                      showCustomDetailToast(
                                        context: context,
                                        addOns: item.addOnsYesNo ?? [],
                                      );
                                    },
                                    borderRadius: BorderRadius.circular(50.ph),
                                    child: Padding(
                                      padding: EdgeInsets.all(5.ph),
                                      child: Image.asset(
                                        AssetRes.circleExclamationIcon,
                                        width: Constants.isTablet ? 10.pw : 16.ph,
                                      ),
                                    ),
                                  ),

                                  /// space
                                  8.pw.spaceHorizontal,
                                ],
                              ),
                            ),

                            /// Timer Container
                            if (getStudentTripStatus(pickupStop?.stopType ?? '', pickupStop?.stopStatus ?? '') == 'waiting')
                              BlocSelector<TripTrackingCubit, TripTrackingState, List<Student>>(
                                selector: (state) => state.studentsList,
                                builder: (context, state) {
                                  return Container(
                                    height: 28.pw,
                                    alignment: Alignment.bottomRight,
                                    padding: EdgeInsets.symmetric(
                                      vertical: 3.ph,
                                      horizontal: 11.pw,
                                    ),
                                    decoration: BoxDecoration(
                                      color: ColorRes.lightGreen,
                                      borderRadius: BorderRadius.circular(
                                        50.pw,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        context.read<TripTrackingCubit>().formatSeconds(item.remainingSeconds ?? 0),
                                        style: styleW400S16.copyWith(
                                          color: ColorRes.darkGreen,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                          ],
                        ),

                        /// space
                        16.ph.spaceVertical,

                        /// Address Row
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Exclamation mark icon
                            SvgAsset(
                              imagePath: AssetRes.locationIcon,
                              height: Constants.isTablet ? 10.pw : 16.pw,
                            ),

                            /// space
                            Constants.isTablet ? 10.pw.spaceHorizontal : 12.pw.spaceHorizontal,

                            /// Name Text
                            Expanded(
                              child: Text(
                                (item.timeframe == "am" ? item.pickupAddress : item.dropOffAddress) ?? '',
                                style: styleW400S16.copyWith(
                                  color: ColorRes.gray,
                                  height: 0,
                                ),
                              ),
                            ),
                          ],
                        ),

                        /// space
                        12.ph.spaceVertical,

                        /// Pickup Time Row
                        Row(
                          children: [
                            /// Clock Icon
                            SvgAsset(
                              imagePath: AssetRes.clockIcon,
                              height: Constants.isTablet ? 10.pw : 14.pw,
                            ),

                            /// space
                            12.pw.spaceHorizontal,

                            /// Name Text
                            Expanded(
                              child: Text(
                                "${context.l10n?.pickup2}: ${pickupStop?.plannedTa ?? pickupStop?.etaTime}",
                                style: styleW400S16.copyWith(
                                  color: ColorRes.gray,
                                ),
                              ),
                            ),
                          ],
                        ),

                        /// space
                        20.ph.spaceVertical,

                        /// Build Status Widget
                        BuildStatusWidget(
                          index: ind,
                          student: item,
                          pickupStop: pickupStop,
                          dropOffStop: dropOffStop,
                          timeframe: item.timeframe,
                          remainingSeconds: item.remainingSeconds ?? 0,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
