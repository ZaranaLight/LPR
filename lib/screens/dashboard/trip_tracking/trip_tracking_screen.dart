import 'package:lpr_driver/common/global_data.dart';
import 'package:lpr_driver/lpr_driver.dart';
import 'package:google_navigation_flutter/google_navigation_flutter.dart'
    as googleMapsNavigator;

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
      body: BlocBuilder<TripTrackingCubit, TripTrackingState>(
        builder: (context, state) {
          return SafeArea(
            child: Column(
              children: [
                /// Back Button
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Constants.horizontalPadding,
                  ),
                  child: Column(
                    children: [
                      /// space
                      9.ph.spaceVertical,

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                    color: Colors.black.withValues(alpha: 0.1),
                                    // subtle shadow
                                    offset: Offset(0, 4),
                                    // horizontal, vertical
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
                                      child: SvgAsset(
                                        imagePath: AssetRes.backIcon,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.topLeft,
                            child: Container(
                              decoration: BoxDecoration(
                                color: ColorRes.white,
                                borderRadius: BorderRadius.horizontal(
                                  left: Radius.circular(30),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    // subtle shadow
                                    offset: Offset(0, 4),
                                    // horizontal, vertical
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
                                      left: Radius.circular(30),
                                    ),
                                  ),
                                  child: InkWell(
                                    borderRadius: BorderRadius.horizontal(
                                      left: Radius.circular(30),
                                    ),
                                    onTap: () {
                                      context
                                          .read<TripTrackingCubit>()
                                          .pageFlipKey
                                          .currentState
                                          ?.flip();
                                      context
                                          .read<TripTrackingCubit>()
                                          .flipView();
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        top: 6.ph,
                                        right: 6.pw,
                                        left: 6.pw,
                                        bottom: 6.ph,
                                      ),
                                      child: SvgAsset(
                                        imagePath: AssetRes.flipIcon,
                                        height: 17.pw,
                                        color: ColorRes.black5,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      /// space
                      9.ph.spaceVertical,
                    ],
                  ),
                ),

                /// Listview Builder
                Expanded(
                  child: PageFlipBuilder(
                    key: context.read<TripTrackingCubit>().pageFlipKey,
                    interactiveFlipEnabled: false,
                    flipAxis: Axis.horizontal,
                    nonInteractiveAnimationDuration: Duration(
                      milliseconds: 2000,
                    ),
                    frontBuilder: (_) =>
                        googleMapsNavigator.GoogleMapsNavigationView(
                          onViewCreated: context
                              .read<TripTrackingCubit>()
                              .onNavigationViewCreated,
                          initialNavigationUIEnabledPreference:
                              googleMapsNavigator
                                  .NavigationUIEnabledPreference
                                  .disabled,
                          initialCameraPosition: CameraPosition(
                            target: LatLng(
                              latitude: GlobalData.latitude,
                              longitude: GlobalData.longitude,
                            ),
                            zoom: 14,
                          ),
                          initialRotateGesturesEnabled: true,
                        ),
                    backBuilder: (_) => TrackingScreen(),
                    maxTilt: 0.003,
                    maxScale: 0.2,
                    onFlipComplete: (isFrontSide) =>
                        debugPrint('front: $isFrontSide'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
