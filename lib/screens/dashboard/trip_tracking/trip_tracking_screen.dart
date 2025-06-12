import 'package:lpr_driver/lpr_driver.dart';

class TripTrackingScreen extends StatelessWidget {
  const TripTrackingScreen({super.key});

  static const routeName = "trip_tracking";

  static Widget builder(BuildContext context) {
    return BlocProvider<TripTrackingCubit>(
      create: (c) => TripTrackingCubit(),
      child: TripTrackingScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BlocBuilder<TripTrackingCubit, TripTrackingState>(
        builder: (context, state) {
          return state.statusList.every((stop) => stop.status == 3)
              ? SafeArea(
                  child: Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: Constants.horizontalPadding,
                      vertical: 0.pw,
                    ),
                    height: 48.ph,
                    child: SubmitButton(
                      onTap: () {
                        context.navigator.pop();
                      },
                      title: context.l10n?.endTrip ?? "",
                    ),
                  ),
                )
              : SizedBox.shrink();
        },
      ),

      body: SafeArea(
        child: Column(
          children: [
            /// Back Button
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Constants.horizontalPadding,
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: Container(
                      decoration: BoxDecoration(
                        color: ColorRes.white,
                        borderRadius: BorderRadius.horizontal(
                          right: Radius.circular(30),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(
                              alpha: 0.1,
                            ), // subtle shadow
                            offset: Offset(0, 4), // horizontal, vertical
                            blurRadius: 10,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: Ink(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.horizontal(
                              right: Radius.circular(30),
                            ),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.horizontal(
                              right: Radius.circular(30),
                            ),
                            onTap: () {
                              context.navigator.pop();
                            },
                            child: Padding(
                              padding: EdgeInsets.only(
                                top: 8.ph,
                                right: 11.pw,
                                left: 8.pw,
                                bottom: 8.ph,
                              ),
                              child: SvgAsset(imagePath: AssetRes.backIcon),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  /// space
                  9.ph.spaceVertical,

                  /// Appbar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Dominion Day School",
                        style: styleW700S24.copyWith(color: ColorRes.black2),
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
                          context.l10n?.pmTrip ?? "",
                          style: styleW400S14.copyWith(color: ColorRes.white),
                        ),
                      ),
                    ],
                  ),

                  /// space
                  22.ph.spaceVertical,

                  /// Next Stop Container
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
                          children: [
                            Text(
                              "Theresa Webb",
                              style: styleW600S16.copyWith(
                                color: ColorRes.black2,
                                height: 0,
                              ),
                            ),

                            Text(
                              "ETA: 5 mins",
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Address Text
                            Expanded(
                              child: Text(
                                "123 Oak Street, Springfiel",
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
                            Constants.isTablet
                                ? 4.pw.spaceHorizontal
                                : 8.pw.spaceHorizontal,

                            Text(
                              "2 miles",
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

            /// Listview Builder
            WaitingTimeListview(),

            /// space
            16.ph.spaceVertical,
          ],
        ),
      ),
    );
  }
}
