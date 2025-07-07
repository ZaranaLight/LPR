import 'package:lpr_driver/lpr_driver.dart';

class BuildStatusWidget extends StatelessWidget {
  const BuildStatusWidget({super.key, required this.student, required this.index, this.stop});

  final Student student;
  final Stop? stop;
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
        key: ValueKey<String>(stop?.stopStatus ?? 'Planned'),
        builder: (context) {
          return BlocBuilder<TripTrackingCubit, TripTrackingState>(
            builder: (context, state) {
              final GlobalKey btnKey = GlobalKey();
              final cubit = context.read<TripTrackingCubit>();
              final status = stop?.stopStatus;
              if (status == 'Planned' || status == 'In-Progress') {
                /// Show waiting time button
                return ColorButton(
                  title: context.l10n?.startWaitingTime ?? "",
                  onTap: () => cubit.updateStatus(index, 'WAITING', student.studentId, stop?.stopId),
                  textColor: ColorRes.primary2,
                  bgColor: ColorRes.white,
                  height: 48.ph,
                  isShowBorder: true,
                );
              } else if (status == 'WAITING') {
                /// Show pick up and no show buttons
                return Row(
                  children: [
                    ///Picked up time
                    Expanded(
                      child: SubmitButton(
                        title: context.l10n?.pickup2 ?? "",
                        onTap: () => cubit.updateStatus(index, 'PICKUP', student.studentId, stop?.stopId),
                      ),
                    ),

                    /// Space between buttons
                    13.pw.spaceHorizontal,

                    ///No Show button with tooltip
                    Expanded(
                      child: student.remainingSeconds! <= 0 ? ColorButton(
                        key: btnKey,
                        title: context.l10n?.noShow ?? "",
                        height: 48.ph,
                        textColor: ColorRes.darkRed,
                        bgColor: ColorRes.lightRed,
                        onTap: () {
                          context.read<TripTrackingCubit>().updateStatus(index, 'NO_SHOW', student.studentId, stop?.stopId);
                        },
                      ) : PopupMenuButton(
                        constraints: BoxConstraints(maxWidth: 90.w),
                        offset: Offset(0, 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8.0)),
                          side: BorderSide(color: ColorRes.red5),
                        ),
                        padding: EdgeInsets.all(12.pw),
                        color: ColorRes.lightRed3,
                        itemBuilder: (con) {
                          return [
                            PopupMenuItem(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    /// Info icon
                                    Container(
                                      decoration: BoxDecoration(
                                        color: ColorRes.red5,
                                        borderRadius: BorderRadius.circular(Constants.isTablet ? 4.pw : 8.pw),
                                      ),
                                      padding: EdgeInsets.all(
                                        Constants.isTablet ? 3.pw : 6.pw,
                                      ),
                                      child: AssetsImg(
                                        imagePath: AssetRes.infoImg,
                                        height: 10.pw,
                                        width: 8.pw,
                                        color: ColorRes.white,
                                      ),
                                    ),

                                    /// Space between icon and text
                                    16.pw.spaceHorizontal,

                                    /// Expanded text
                                    Expanded(
                                      child: Text(
                                        context.l10n?.youShouldWaitForMoreMinutesBeforePick ?? "",
                                        style: styleW400S16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ];
                        },
                        child: ColorButton(
                          key: btnKey,
                          title: context.l10n?.noShow ?? "",
                          height: 48.ph,
                          textColor: ColorRes.darkRed,
                          bgColor: ColorRes.lightRed,
                        ),
                      ),
                    ),
                  ],
                );
              } else if (status == 'Pickup') {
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
                          context.read<TripTrackingCubit>().updateStatus(index, 'DROP_OFF', student.studentId, stop?.stopId);
                        },
                      ),
                    ),
                  ],
                );
              } else if (status == 'DROP_OFF') {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ///Picked up and dropped off times
                    Text(
                      "Picked Up: 08:00",
                      style: styleW400S16.copyWith(color: ColorRes.darkGreen),
                      textAlign: TextAlign.start,
                    ),

                    /// Space between times
                    SizedBox(
                      child: AssetsImg(
                        imagePath: AssetRes.rowLineImg,
                        width: 49.pw,
                      ),
                    ),

                    /// Dropped off time
                    Text(
                      "${context.l10n?.droppedOff}: ${DateTime.now().hour}:${DateTime.now().minute}",
                      style: styleW400S16.copyWith(color: ColorRes.darkGreen),
                      textAlign: TextAlign.start,
                    ),
                  ],
                );
              } else if (status == 'NO_SHOW') {
                return PopupMenuButton(
                  constraints: BoxConstraints(maxWidth: 90.w),
                  offset: Offset(0, 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(16.0)),
                    side: BorderSide(color: ColorRes.primary2),
                  ),
                  padding: EdgeInsets.all(12.pw),
                  color: ColorRes.white,
                  borderRadius: BorderRadius.circular(5.pw),
                  itemBuilder: (con) {
                    return [
                      PopupMenuItem(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              /// Info icon
                              AssetsImg(
                                imagePath: AssetRes.phoneImg,
                                width: Constants.horizontalPadding,
                              ),

                              /// Space between icon and text
                              16.pw.spaceHorizontal,

                              /// Expanded text
                              Expanded(
                                child: Text(
                                  context.l10n?.callTheDispatchTeamForNoShow ?? "",
                                  style: styleW400S16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ];
                  },
                  child: Align(
                    alignment: Alignment(-1, 1),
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
