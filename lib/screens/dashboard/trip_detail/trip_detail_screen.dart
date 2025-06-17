import 'package:google_navigation_flutter/google_navigation_flutter.dart';
import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/trip_detail/marker_screen.dart';

class TripDetailScreen extends StatelessWidget {
  const TripDetailScreen({super.key});

  static const routeName = "trip_detail";

  static Widget builder(BuildContext context) {
    final bool isScheduleScreen = context.args == true;
    return BlocProvider<TripDetailCubit>(
      create: (c) => TripDetailCubit(isScheduleScreen),
      child: TripDetailScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripDetailCubit, TripDetailState>(
      builder: (context, state) {
        return Scaffold(
          bottomNavigationBar: BottomButtonWidget(
            isScheduleScreen: state.isScheduleScreen,
          ),
          backgroundColor: ColorRes.white,
          body: StackedLoader(
            loading: state.loader,

            child: Stack(
              children: [
                GoogleMapsNavigationView(
                  initialCameraPosition: CameraPosition(
                    target: LatLng(latitude: 21.2215, longitude: 72.9022),
                    zoom: 18.0,
                  ),
                  onViewCreated: context.read<TripDetailCubit>().onViewCreated,
                ),
                // NavigationViewWithMarkers(),
                // GoogleMapsNavigationView(
                //   onViewCreated: (controller) {
                //     context.read<TripDetailCubit>().setController(controller);
                //   },
                //
                //   initialNavigationUIEnabledPreference:
                //       NavigationUIEnabledPreference.disabled,
                //   onMarkerClicked: (markerId) {
                //     // context.read<TripDetailCubit>().selectMarker(markerId);
                //   },
                //   onMarkerDrag: (markerId, position) {},
                //   onMarkerDragEnd: (markerId, position) {},
                //   onMarkerInfoWindowClicked: (markerId) {},
                // ),
                // NavigationViewWithMarkers(),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Space
                    60.ph.spaceVertical,

                    /// App Bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        /// Back Button
                        Padding(
                          padding: EdgeInsets.only(
                            left: Constants.horizontalPadding,
                          ),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: context.navigator.pop,
                                borderRadius: BorderRadius.circular(5),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Center(
                                    child: SvgAsset(
                                      imagePath: AssetRes.arrowLeftIcon,
                                      width: Constants.isTablet ? 15.pw : 20.pw,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        /// Title
                        SizedBox(
                          width: Constants.isTablet ? 60.h : 30.h,
                          child: Center(
                            child: Text(
                              context.l10n?.tripDetails ?? "",
                              style: styleW600S20,
                            ),
                          ),
                        ),
                      ],
                    ),

                    /// Space
                    24.ph.spaceVertical,

                    /// Trip Detail Card
                    Expanded(
                      child: DraggableScrollableSheet(
                        initialChildSize: 0.57,
                        minChildSize: 0.3,
                        maxChildSize: 1,
                        builder: (context, scrollController) {
                          return BlocBuilder<TripDetailCubit, TripDetailState>(
                            builder: (context, stops) {
                              return Container(
                                width: double.infinity,
                                padding: EdgeInsets.only(top: 16.ph),
                                decoration: BoxDecoration(
                                  color: ColorRes.white,
                                  border: Border.all(
                                    color: ColorRes.borderColor,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: ColorRes.black.withValues(
                                        alpha: 0.1,
                                      ), // #0000001A = 10% black
                                      offset: Offset(0, -10),
                                      blurRadius: 15,
                                      spreadRadius: 0,
                                    ),
                                    BoxShadow(
                                      color: ColorRes.black.withValues(
                                        alpha: 0.1,
                                      ), // #0000001A = 10% black
                                      offset: Offset(0, -4),
                                      blurRadius: 6,
                                      spreadRadius: 0,
                                    ),
                                  ],
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(
                                      Constants.horizontalPadding,
                                    ),
                                    topRight: Radius.circular(
                                      Constants.horizontalPadding,
                                    ),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    ///Gray lone
                                    Container(
                                      width: 48.pw,
                                      height: 4.pw,
                                      decoration: BoxDecoration(
                                        color: ColorRes.borderColor,
                                        border: Border.all(
                                          color: ColorRes.borderColor,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          9999.pw,
                                        ),
                                      ),
                                    ),

                                    /// Space
                                    Constants.isTablet
                                        ? 5.ph.spaceVertical
                                        : 22.ph.spaceVertical,

                                    ///Spa
                                    Expanded(
                                      child: RawScrollbar(
                                        controller: scrollController,
                                        thickness: Constants.isTablet
                                            ? 4.pw
                                            : 8.pw,
                                        interactive: true,
                                        thumbVisibility: true,

                                        // Optional: makes scrollbar always visible
                                        trackColor: ColorRes.greyShade9,
                                        radius: Radius.circular(20.pw),
                                        child: CustomListView(
                                          itemCount: 10,
                                          controller: scrollController,
                                          separatorBuilder: (context, index) {
                                            return Container(
                                              width: double.infinity,
                                            );
                                          },
                                          itemBuilder: (context, index) {
                                            return TripDetailBottomSheetWidget(
                                              index: index,
                                              onTapPickUp: () {
                                                context.navigator.pushNamed(
                                                  TripTrackingScreen.routeName,
                                                );
                                              },
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
