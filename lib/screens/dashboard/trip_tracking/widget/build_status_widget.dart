import 'package:lpr_driver/lpr_driver.dart';

class BuildStatusWidget extends StatelessWidget {
  const BuildStatusWidget({
    super.key,
    required this.studentStatus,
    required this.student,
    required this.timeframe,
    required this.index,
    this.stop,
    this.remainingSeconds = 0,
  });

  final int remainingSeconds;
  final String studentStatus;
  final Student student;
  final String? timeframe;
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
        key: ValueKey<String>(studentStatus),
        builder: (context) {
          return BlocBuilder<TripTrackingCubit, TripTrackingState>(
            builder: (context, state) {
              final GlobalKey btnKey = GlobalKey();
              final cubit = context.read<TripTrackingCubit>();
              final status = studentStatus;

              if (timeframe == 'am') {
                return status == 'pending'
                    ? ColorButton(
                        title: context.l10n?.startWaitingTime ?? "",
                        onTap: () => cubit.updateStatus(
                          context,
                          index,
                          'Waiting',
                          timeframe,
                          student.studentId,
                          remainingSeconds,
                          stop?.stopId,
                        ),
                        textColor: ColorRes.primary2,
                        bgColor: ColorRes.white,
                        height: 48.ph,
                        isShowBorder: true,
                      )
                    : Row(
                        children: [
                          /// Picked Up Button or Picked Up Time or No Show Time
                          status == 'waiting' ? Expanded(
                                  child: SubmitButton(
                                    title: context.l10n?.pickup2 ?? "",
                                    onTap: () => cubit.updateStatus(
                                      context,
                                      index,
                                      'Pickup',
                                      timeframe,
                                      student.studentId,
                                      remainingSeconds,
                                      stop?.stopId,
                                    ),
                                  ),
                                )
                              : status == 'pickup' || status == 'drop_off'
                              ? Expanded(
                                  child: Text(
                                    "${context.l10n?.pickedUP}: ${stop?.etaTime}",
                                    style: styleW400S16.copyWith(
                                      color: ColorRes.darkGreen,
                                    ),
                                  ),
                                )
                              : status == 'no_show'
                              ? Expanded(
                                  child: Text(
                                    "${context.l10n?.noShow}: ${stop?.etaTime}",
                                    style: styleW400S16.copyWith(
                                      color: ColorRes.darkRed,
                                    ),
                                  ),
                                )
                              : const SizedBox(),

                          /// Space between buttons
                          13.pw.spaceHorizontal,

                          ///No Show Button or Drop Off Button or Drop Off Time or Empty Widget
                          if (status == 'waiting')
                            Expanded(
                              child: ColorButton(
                                key: btnKey,
                                title: context.l10n?.noShow ?? "",
                                height: 48.ph,
                                textColor: ColorRes.darkRed,
                                bgColor: ColorRes.lightRed,
                                onTap: () {
                                  context
                                      .read<TripTrackingCubit>()
                                      .updateStatus(
                                        context,
                                        index,
                                        'No_show',
                                        timeframe,
                                        student.studentId,
                                        remainingSeconds,
                                        stop?.stopId,
                                      );
                                },
                              ),
                            )
                          else
                            status == 'pickup'
                                ? Expanded(
                                    child: SubmitButton(
                                      title: context.l10n?.dropOff ?? "",
                                      onTap: () {
                                        context
                                            .read<TripTrackingCubit>()
                                            .updateStatus(
                                          context,
                                              index,
                                              'Drop_off',
                                              timeframe,
                                              student.studentId,
                                              remainingSeconds,
                                              stop?.stopId,
                                            );
                                      },
                                    ),
                                  )
                                : status == 'drop_off'
                                ? Text(
                                    "${context.l10n?.droppedOff}: ${stop?.etaTime}",
                                    style: styleW400S16.copyWith(
                                      color: ColorRes.darkGreen,
                                    ),
                                    textAlign: TextAlign.start,
                                  )
                                : const SizedBox(),
                        ],
                      );
              } else {
                return Row(
                  children: [
                    /// Picked Up Button or Picked Up Time
                    status == 'pending'
                        ? Expanded(
                            child: SubmitButton(
                              title: context.l10n?.pickup2 ?? "",
                              onTap: () => cubit.updateStatus(
                                context,
                                index,
                                'Pickup',
                                timeframe,
                                student.studentId,
                                remainingSeconds,
                                stop?.stopId,
                              ),
                            ),
                          )
                        : status == 'pickup' || status == 'drop_off'
                        ? Expanded(
                            child: Text(
                              "${context.l10n?.pickedUP}: ${stop?.etaTime}",
                              style: styleW400S16.copyWith(
                                color: ColorRes.darkGreen,
                              ),
                            ),
                          )
                        : const SizedBox(),

                    /// Space between buttons
                    13.pw.spaceHorizontal,

                    /// Drop Off Button or Drop Off Time or Empty Widget
                    status == 'pending' || status == 'pickup'
                        ? Expanded(
                            child: SubmitButton(
                              title: context.l10n?.dropOff ?? "",
                              onTap: () {
                                context.read<TripTrackingCubit>().updateStatus(
                                  context,
                                  index,
                                  'Drop_off',
                                  timeframe,
                                  student.studentId,
                                  remainingSeconds,
                                  stop?.stopId,
                                );
                              },
                            ),
                          )
                        : status == 'drop_off'
                        ? Text(
                            "${context.l10n?.droppedOff}: ${stop?.etaTime}",
                            style: styleW400S16.copyWith(
                              color: ColorRes.darkGreen,
                            ),
                            textAlign: TextAlign.start,
                          )
                        : const SizedBox(),
                  ],
                );
              }
            },
          );
        },
      ),
    );
  }
}
