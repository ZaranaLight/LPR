import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/trip_tracking/widget/build_status_widget.dart';

class WaitingTimeListview extends StatelessWidget {
  const WaitingTimeListview({super.key});

  @override
  Widget build(BuildContext context) {
    return
    /// Listview Builder
    BlocBuilder<TripTrackingCubit, TripTrackingState>(
      builder: (context, state) {
        return Expanded(
          child: RawScrollbar(
            controller: context.read<TripTrackingCubit>().scrollController,
            thickness: Constants.isTablet?4.pw: 8.pw,
            trackColor: ColorRes.greyShade9,

            radius: Radius.circular(20.pw),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Constants.horizontalPadding,
              ),
              child: CustomListView(
                controller: context.read<TripTrackingCubit>().scrollController,
                itemCount: state.statusList.length,
                separatorBuilder: (p0, p1) {
                  return Divider(color: ColorRes.borderColor, height: 1);
                },
                itemBuilder: (context, ind) {
                  final item = state.statusList[ind];
                  return Container(
                    padding: EdgeInsets.only(
                      top: 20.ph,
                      bottom: ind + 1 == state.statusList.length
                          ? Constants.safeAreaPadding.bottom + 20.pw
                          : 20.pw,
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
                                      item.name,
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
                                      SpecialInstructionPopup.show(
                                        context: context,
                                      );
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 3.0),
                                      child: Image.asset(
                                        AssetRes.circleExclamationIcon,
                                        width: Constants.isTablet
                                            ? 10.pw
                                            : 16.ph,
                                      ),
                                    ),
                                  ),

                                  /// space
                                  8.pw.spaceHorizontal,
                                ],
                              ),
                            ),

                            /// Timer Container
                            if (item.status == 1)
                              Container(
                                height: 28.pw,
                                alignment: Alignment.bottomRight,
                                padding: EdgeInsets.symmetric(
                                  vertical: 3.ph,
                                  horizontal: 11.pw,
                                ),
                                decoration: BoxDecoration(
                                  color: ColorRes.lightGreen,
                                  borderRadius: BorderRadius.circular(9999.pw),
                                ),
                                child: Center(
                                  child: Text(
                                    context
                                        .read<TripTrackingCubit>()
                                        .formatSeconds(item.remainingSeconds),
                                    style: styleW400S16.copyWith(
                                      color: ColorRes.darkGreen,
                                    ),
                                  ),
                                ),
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
                              width: 12.pw,

                              height: Constants.isTablet ? 10.pw : 16.pw,
                            ),

                            /// space
                            Constants.isTablet
                                ? 10.pw.spaceHorizontal
                                : 12.pw.spaceHorizontal,

                            /// Name Text
                            Expanded(
                              child: Text(
                                item.address,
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
                              width: Constants.isTablet ? 10.pw : 14.pw,
                            ),

                            /// space
                            12.pw.spaceHorizontal,

                            /// Name Text
                            Expanded(
                              child: Text(
                                "${context.l10n?.pickup}: 08:15 PM",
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
                        BuildStatusWidget(index: ind, stop: item),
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
