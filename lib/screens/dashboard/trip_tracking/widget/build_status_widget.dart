import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/trip_tracking/widget/show_custom_tooltip.dart';

class BuildStatusWidget extends StatelessWidget {
  const BuildStatusWidget({super.key, required this.stop, required this.index});

  final TripStop stop;
  final int index;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: 150.milliseconds,
      transitionBuilder: (Widget child, Animation<double> animation) {
        return ScaleTransition(
          scale: Tween<double>(begin: 0.8, end: 1).animate(animation),
          child: child,
        );
      },
      child: Builder(
        key: ValueKey<int>(stop.status),
        builder: (context) {
          return BlocBuilder<TripTrackingCubit, TripTrackingState>(
            builder: (context, state) {
              final GlobalKey btnKey = GlobalKey();
              final cubit = context.read<TripTrackingCubit>();
              final status = stop.status;
              if (status == 0) {
                /// Show waiting time button
                return ColorButton(
                  title: context.l10n?.startWaitingTime ?? "",
                  onTap: () => cubit.updateStatus(index, 1),
                  textColor: ColorRes.primary2,
                  bgColor: ColorRes.white,
                  height: 48.pw,
                  isShowBorder: true,
                );
              } else if (status == 1) {
                /// Show pick up and no show buttons
                return Row(
                  children: [
                    ///Picked up time
                    Expanded(
                      child: SubmitButton(
                        title: context.l10n?.pickup2 ?? "",
                        onTap: () => cubit.updateStatus(index, 2),
                      ),
                    ),

                    /// Space between buttons
                    13.pw.spaceHorizontal,

                    ///No Show button with tooltip
                    Expanded(
                      child: ColorButton(
                        key: btnKey,
                        title: context.l10n?.noShow ?? "",
                        height: 48.pw,
                        textColor: ColorRes.darkRed,
                        bgColor: ColorRes.lightRed,
                        onTap: () {
                          if (stop.remainingSeconds <= 0) {
                            // Timer is done — allow No Show
                            context.read<TripTrackingCubit>().updateStatus(
                              index,
                              4,
                            );
                          } else {
                            showCustomTooltip(
                              context: context,
                              key: btnKey,
                              textStyle: styleW400S16.copyWith(
                                color: ColorRes.black5,
                              ),
                              decoration: BoxDecoration(
                                color: ColorRes.lightRed,
                                borderRadius: BorderRadius.circular(8.pw),
                                border: Border.all(color: ColorRes.red5),
                              ),
                              message:
                                  context
                                      .l10n
                                      ?.youShouldWaitForMoreMinutesBeforePick ??
                                  "",
                              icon: Container(
                                decoration: BoxDecoration(
                                  color: ColorRes.red5,
                                  borderRadius: BorderRadius.circular(8.pw),
                                ),
                                padding: EdgeInsets.all(6.pw),
                                child: AssetsImg(
                                  imagePath: AssetRes.infoImg,
                                  height: 10.pw,
                                  width: 8.pw,
                                  color: ColorRes.white,
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ],
                );
              } else if (status == 2) {
                return Row(
                  children: [
                    /// Picked up time
                    Expanded(
                      child: Text(
                        "Picked Up: 08:00",
                        style: styleW400S16.copyWith(color: ColorRes.darkGreen),
                      ),
                    ),

                    /// Space between buttons
                    13.pw.spaceHorizontal,

                    ///Drop off button
                    Expanded(
                      child: SubmitButton(
                        title: context.l10n?.dropOff ?? "",
                        onTap: () {
                          context.read<TripTrackingCubit>().updateStatus(
                            index,
                            3,
                          );
                        },
                      ),
                    ),
                  ],
                );
              } else if (status == 3) {
                return Row(
                  children: [
                    ///Picked up and dropped off times
                    Expanded(
                      child: Text(
                        "Picked Up: 08:00",
                        style: styleW400S16.copyWith(color: ColorRes.darkGreen),
                        textAlign: TextAlign.start,
                      ),
                    ),

                    /// Space between times
                    SizedBox(
                      child: AssetsImg(
                        imagePath: AssetRes.rowLineImg,
                        width: 49.pw,
                      ),
                    ),

                    ///Space between times
                    16.pw.spaceHorizontal,

                    /// Dropped off time
                    Expanded(
                      child: Text(
                        "${context.l10n?.droppedOff}: ${DateTime.now().hour}:${DateTime.now().minute}",
                        style: styleW400S16.copyWith(color: ColorRes.darkGreen),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                );
              } else if (status == 4) {
                return Align(
                  alignment: Alignment(-1, 1),
                  child: InkWell(
                    key: btnKey,
                    onTap: () {
                      showCustomTooltip(
                        context: context,
                        padding: EdgeInsets.all(8.pw),
                        key: btnKey,
                        textStyle: styleW400S16.copyWith(
                          color: ColorRes.black5,
                        ),
                        decoration: BoxDecoration(
                          color: ColorRes.white,
                          borderRadius: BorderRadius.circular(16.pw),
                          border: Border.all(color: ColorRes.primary2),
                        ),
                        message:
                            context.l10n?.callTheDispatchTeamForNoShow ?? "",
                        icon: AssetsImg(
                          imagePath: AssetRes.phoneImg,
                          width: 28.pw,
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(5),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 5.ph,
                        horizontal: 10.pw,
                      ),
                      child: Text(
                        "${context.l10n?.noShow}: 08:15 AM",
                        style: styleW400S16.copyWith(
                          color: ColorRes.darkRed,
                          height: 0,
                        ),
                      ),
                    ),
                  ),
                );
              } else {
                return const SizedBox();
              }
            },
          );
        },
      ),
    );
  }
}
