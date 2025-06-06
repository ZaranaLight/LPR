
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
          
          child: Scrollbar(
            controller: context.read<TripTrackingCubit>().scrollController,
            thumbVisibility: true,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.ph),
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
                                    child: Image.asset(
                                      AssetRes.circleExclamationIcon,
                                      width: 16.ph,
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
                                    context.read<TripTrackingCubit>().formatSeconds(
                                      item.remainingSeconds,
                                    ),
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
                              height: 16.pw,
                            ),

                            /// space
                            12.pw.spaceHorizontal,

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
                            // InfoPopupWidget(
                            //   customContent: () => Container(
                            //     width: 100.w,
                            //     padding: EdgeInsets.all(16.ph),
                            //     margin: const EdgeInsets.symmetric(
                            //       horizontal: 16.0,
                            //     ),
                            //     decoration: BoxDecoration(
                            //       color: ColorRes.lightRed,
                            //       borderRadius: BorderRadius.circular(10),
                            //       border: Border.all(color: ColorRes.darkRed),
                            //     ),
                            //     child: Row(
                            //       children: [
                            //         SvgAsset(
                            //           imagePath: AssetRes.redSquareExclamation,
                            //         ),
                            //
                            //         12.pw.spaceHorizontal,
                            //
                            //         Expanded(
                            //           child: Text(
                            //             context
                            //                 .l10n
                            //                 ?.youShouldWaitForMoreMinutesBeforePickup ??
                            //                 "",
                            //             style: styleW400S16.copyWith(
                            //               color: ColorRes.black5,
                            //             ),
                            //           ),
                            //         ),
                            //       ],
                            //     ),
                            //   ),
                            //   arrowTheme: const InfoPopupArrowTheme(
                            //     arrowSize: Size(0, 0),
                            //   ),
                            //   dismissTriggerBehavior:
                            //   PopupDismissTriggerBehavior.onTapArea,
                            //   areaBackgroundColor: Colors.transparent,
                            //   indicatorOffset: Offset.zero,
                            //   contentOffset: Offset.zero,
                            //   child: SvgAsset(imagePath: AssetRes.clockIcon,width: 14.pw,),
                            // ),
                            /// Clock Icon
                            SvgAsset(imagePath: AssetRes.clockIcon, width: 14.pw),

                            /// space
                            12.pw.spaceHorizontal,

                            /// Name Text
                            Expanded(
                              child: Text(
                                "${context.l10n?.pickup}: 08:15 PM",
                                style: styleW400S16.copyWith(color: ColorRes.gray),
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
