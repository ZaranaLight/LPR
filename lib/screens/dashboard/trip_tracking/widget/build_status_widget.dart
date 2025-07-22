import 'package:dotted_line/dotted_line.dart';
import 'package:lpr_driver/lpr_driver.dart';

class BuildStatusWidget extends StatelessWidget {
  const BuildStatusWidget({
    super.key,
    required this.student,
    required this.timeframe,
    required this.index,
    this.pickupStop,
    this.dropOffStop,
    this.remainingSeconds = 0,
  });

  final int remainingSeconds;
  final Student student;
  final String? timeframe;
  final Stop? pickupStop;
  final Stop? dropOffStop;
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
      child: BlocBuilder<TripTrackingCubit, TripTrackingState>(
        builder: (context, state) {
          final GlobalKey btnKey = GlobalKey();
          final cubit = context.read<TripTrackingCubit>();
          final pickupStatus = getStudentTripStatus(pickupStop, student.studentId ?? 0);
          final dropOffStatus = getStudentTripStatus(dropOffStop, student.studentId ?? 0);

          if (timeframe == 'am') {
            return pickupStatus == 'pending' ? ColorButton(
              title: context.l10n?.startWaitingTime ?? "",
              onTap: () => cubit.updateStatus(
                context,
                index,
                'Waiting',
                timeframe,
                student.studentId,
                remainingSeconds,
                pickupStop?.stopId,
              ),
              textColor: ColorRes.primary2,
              bgColor: ColorRes.white,
              height: 48.ph,
              isShowBorder: true,
            ) : Row(
              children: [
                /// Picked Up Button or Picked Up Time or No Show Time
                pickupStatus == 'waiting' ? Expanded(
                  child: SubmitButton(
                    title: context.l10n?.pickup2 ?? "",
                    onTap: () => cubit.updateStatus(
                      context,
                      index,
                      'PICKUP_DONE',
                      timeframe,
                      student.studentId,
                      remainingSeconds,
                      pickupStop?.stopId,
                    ),
                  ),
                ) : pickupStatus == 'pickup' || dropOffStatus == 'drop_off' ? Expanded(
                  child: Text(
                    "${context.l10n?.pickedUp}: ${pickupStop?.etaTime}",
                    style: styleW400S16.copyWith(
                      color: ColorRes.darkGreen,
                    ),
                  ),
                ) : pickupStatus == 'no_show_request' ? Expanded(
                  child: Text(
                    "${context.l10n?.noShowRequested}",
                    style: styleW400S16.copyWith(
                      color: ColorRes.darkRed,
                    ),
                  ),
                ) : pickupStatus == 'no_show' ? Expanded(
                  child: Text(
                    "${context.l10n?.noShow}: ${pickupStop?.etaTime}",
                    style: styleW400S16.copyWith(
                      color: ColorRes.darkRed,
                    ),
                  ),
                ) : const SizedBox(),

                /// Space between buttons
                13.pw.spaceHorizontal,

                /// dotted line between buttons or empty widget
                pickupStatus == 'pickup' && dropOffStatus == 'drop_off' ? Expanded(
                  child: DottedLine(
                    dashColor: ColorRes.green,
                  ),
                ) : const SizedBox(),

                /// Space between buttons or empty widget
                pickupStatus == 'pickup' && dropOffStatus == 'drop_off' ? 13.pw.spaceHorizontal : const SizedBox(),

                ///No Show Button or Drop Off Button or Drop Off Time or Empty Widget
                if (pickupStatus == 'waiting')
                  Expanded(
                    child: ColorButton(
                      key: btnKey,
                      title: context.l10n?.noShow ?? "",
                      height: 48.ph,
                      textColor: ColorRes.darkRed,
                      bgColor: ColorRes.lightRed,
                      onTap: () {
                        context.read<TripTrackingCubit>().updateStatus(
                          context,
                          index,
                          'NO_SHOW_REQUEST',
                          timeframe,
                          student.studentId,
                          remainingSeconds,
                          pickupStop?.stopId,
                        );
                      },
                    ),
                  )
                else
                  dropOffStatus == 'drop_off' ? Text(
                    "${context.l10n?.droppedOff}: ${dropOffStop?.etaTime}",
                    style: styleW400S16.copyWith(
                      color: ColorRes.darkGreen,
                    ),
                    textAlign: TextAlign.start,
                  ) : pickupStatus == 'pickup' ? Expanded(
                    child: SubmitButton(
                      title: context.l10n?.dropOff ?? "",
                      onTap: () {
                        context.read<TripTrackingCubit>().updateStatus(
                          context,
                          index,
                          'DROP_OFF_DONE',
                          timeframe,
                          student.studentId,
                          remainingSeconds,
                          dropOffStop?.stopId,
                        );
                      },
                    ),
                  ) : const SizedBox(),
              ],
            );
          } else {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                /// Picked Up Button or Picked Up Time
                pickupStatus == 'pending' ? Expanded(
                  child: SubmitButton(
                    title: context.l10n?.pickup2 ?? "",
                    onTap: () => cubit.updateStatus(
                      context,
                      index,
                      'PICKUP_DONE',
                      timeframe,
                      student.studentId,
                      remainingSeconds,
                      pickupStop?.stopId,
                    ),
                  ),
                ) : pickupStatus == 'pickup' || dropOffStatus == 'drop_off' ? Flexible(
                  flex: 2,
                  child: Text(
                    "${context.l10n?.pickedUp}: ${pickupStop?.etaTime}",
                    style: styleW400S16.copyWith(
                      color: ColorRes.darkGreen,
                    ),
                  ),
                ) : const SizedBox(),

                /// Space between buttons
                13.pw.spaceHorizontal,

                /// dotted line between buttons or empty widget
                pickupStatus == 'pickup' && dropOffStatus == 'drop_off' ? Expanded(
                  child: DottedLine(
                    dashColor: ColorRes.green,
                  ),
                ) : const SizedBox(),

                /// Space between buttons or empty widget
                pickupStatus == 'pickup' && dropOffStatus == 'drop_off' ? 13.pw.spaceHorizontal : const SizedBox(),

                /// Drop Off Button or Drop Off Time or Empty Widget
                pickupStatus == 'pending' || (pickupStatus == 'pickup' && dropOffStatus == 'pending') ? Expanded(
                  child: SubmitButton(
                    title: context.l10n?.dropOff ?? "",
                    enable: pickupStatus == 'pickup',
                    onTap: () => context.read<TripTrackingCubit>().updateStatus(
                      context,
                      index,
                      'DROP_OFF_DONE',
                      timeframe,
                      student.studentId,
                      remainingSeconds,
                      dropOffStop?.stopId,
                    ),
                  ),
                ) : dropOffStatus == 'drop_off' ? Flexible(
                  flex: 2,
                  child: Text(
                    "${context.l10n?.droppedOff}: ${dropOffStop?.etaTime}",
                    style: styleW400S16.copyWith(
                      color: ColorRes.darkGreen,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ) : const SizedBox(),
              ],
            );
          }
        },
      ),
    );
  }
}
