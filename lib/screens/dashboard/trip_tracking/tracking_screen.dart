import 'package:lpr_driver/lpr_driver.dart';

class TrackingScreen extends StatelessWidget {
  final BuildContext parentContext;

  const TrackingScreen({super.key, required this.parentContext});

  @override
  Widget build(BuildContext context) {
    final context = parentContext;
    return BlocBuilder<TripTrackingCubit, TripTrackingState>(
      bloc: context.read<TripTrackingCubit>(),
      builder: (context, state) {
        return StackedLoader(
          loading: state.loader,
          child: Scaffold(
            bottomNavigationBar: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /*/// Space
                10.ph.spaceVertical,

                /// Estimates Arrival At School Row
                Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: Constants.horizontalPadding,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      /// space
                      SvgAsset(imagePath: AssetRes.clockIcon, height: 14.ph),

                      /// space
                      8.pw.spaceHorizontal,

                      /// Estimates Arrival At School Text
                      Flexible(
                        child: Text(
                          context.l10n?.estimatesArrivalAtSchool ?? "",
                          style: styleW400S16.copyWith(
                            color: ColorRes.gray,
                            height: 0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),*/

                /// Space
                10.ph.spaceVertical,

                /// End Trip Button
                SafeArea(
                  child: Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: Constants.horizontalPadding,
                      vertical: 10.ph,
                    ),
                    height: 48.ph,
                    child: ColorButton(
                      loading: state.loader,
                      bgColor: state.isTripCompleted ? ColorRes.primary2 : ColorRes.borderColor,
                      textColor: state.isTripCompleted ? ColorRes.white : ColorRes.greyShade6,
                      onTap: () {
                        if (state.isTripCompleted) {
                          openAppDialog(
                            context,
                            title: '${context.l10n?.markAsCompleted}?',
                            description: '${context.l10n?.areYouSureYouWantToMarkThisAsCompleted}?',
                            submitText: context.l10n?.yes ?? "",
                            cancelText: context.l10n?.no ?? "",
                            submitAction: () async {
                              await context.read<TripTrackingCubit>().close();

                              if(!context.mounted) return;
                              context.navigator.pop();
                              context.navigator.pushReplacementNamed(DashboardScreen.routeName);
                            }
                          );
                        }
                      },
                      title: context.l10n?.success ?? "",
                    ),
                  ),
                ),
              ],
            ),
            body: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    right: Constants.horizontalPadding,
                    left: Constants.horizontalPadding,
                    bottom: Constants.safeAreaPadding.bottom,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              (state.tripDetails!.routeData.students ?? []).first.institutionName ?? '',
                              style: styleW700S24.copyWith(
                                color: ColorRes.black2,
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.pw,
                              vertical: 6.ph,
                            ),
                            decoration: BoxDecoration(
                              color: ColorRes.primary,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Text(
                              (state.tripDetails?.routeData.timeframe == 'am' ? context.l10n?.amTrip : context.l10n?.pmTrip) ?? '',
                              style: styleW400S14.copyWith(
                                color: ColorRes.white,
                              ),
                            ),
                          ),
                        ],
                      ),

                      /// space
                      22.ph.spaceVertical,

                      /// Next Stop Container
                      if (state.isTripCompleted)
                        SizedBox()
                      else
                        Container(
                          padding: EdgeInsets.all(16.pw),
                          decoration: BoxDecoration(
                            color: ColorRes.white,
                            borderRadius: BorderRadius.circular(16.pw),
                            border: Border.all(
                              color: ColorRes.borderColor,
                              width: 0.5,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.l10n?.nextStop ?? "",
                                style: styleW400S20.copyWith(
                                  color: ColorRes.primary,
                                  height: 0,
                                ),
                              ),

                              /// space
                              14.ph.spaceVertical,

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Flexible(
                                    child: Text(
                                      state.nextStopName,
                                      style: styleW600S16.copyWith(
                                        color: ColorRes.black2,
                                        height: 0,
                                      ),
                                    ),
                                  ),

                                  /// space
                                  8.pw.spaceHorizontal,

                                  Text(
                                    "ETA: ${state.nextStopEstimatedTime}",
                                    style: styleW400S16.copyWith(
                                      color: ColorRes.gray,
                                      height: 0,
                                    ),
                                  ),
                                ],
                              ),

                              ///Space
                              14.ph.spaceVertical,

                              ///Address
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  /// Address Text
                                  Flexible(
                                    child: Text(
                                      state.nextStopAddress,
                                      style: styleW400S16.copyWith(
                                        color: ColorRes.gray,
                                        height: 0,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),

                                  /// space
                                  8.pw.spaceHorizontal,

                                  /// Road Icon
                                  SvgAsset(
                                    imagePath: AssetRes.roadIcon,
                                    width: Constants.isTablet ? 8.pw : 14.pw,
                                  ),

                                  /// space
                                  Constants.isTablet ? 4.pw.spaceHorizontal : 8.pw.spaceHorizontal,

                                  Text(
                                    state.nextStopEstimatedDistance,
                                    style: styleW400S16.copyWith(
                                      color: ColorRes.greyShade2,
                                      height: 0,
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
                WaitingTimeListview(routeData: state.tripDetails!.routeData),
              ],
            ),
          ),
        );
      },
    );
  }
}
