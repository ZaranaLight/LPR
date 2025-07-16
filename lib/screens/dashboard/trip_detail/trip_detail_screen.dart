import 'package:lpr_driver/lpr_driver.dart';

class TripDetailScreen extends StatefulWidget {
  const TripDetailScreen({super.key});

  static const routeName = "trip_detail";

  static Widget builder(BuildContext context) {
    final argsModel = context.args is TripDetailArgs ? context.args as TripDetailArgs : null;

    return BlocProvider<TripDetailCubit>(
      create: (c) => TripDetailCubit(argsModel),
      child: TripDetailScreen(),
    );
  }

  @override
  State<TripDetailScreen> createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends State<TripDetailScreen> {

  @override
  void dispose() {
    try {
      GoogleMapsNavigator.cleanup();
    } catch (e) {
      debugPrint(e.toString());
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripDetailCubit, TripDetailState>(
      builder: (context, state) {
        final routeData = state.tripDetails?.routeData;
        
        return Scaffold(
          bottomNavigationBar: BottomButtonWidget(
            isTripScreen: state.tripDetails!.isTripScreen,
            isTripInProgress: routeData?.tripStatus?.toLowerCase().toTripStatus() == TripStatus.active,
            onTap: () => context.read<TripDetailCubit>().updateTripStatus(context),
          ),
          backgroundColor: ColorRes.white,
          body: Stack(
            children: [
              /// Map Screen
              GoogleMapsNavigationView(
                onViewCreated: context.read<TripDetailCubit>().onViewCreated,
                initialCameraPosition: CameraPosition(
                  target: LatLng(
                    latitude: GlobalData.latitude,
                    longitude: GlobalData.longitude,
                  ),
                ),
                initialMapType: MapType.terrain,
                initialNavigationUIEnabledPreference: NavigationUIEnabledPreference.disabled,
                initialCompassEnabled: false,
                initialMapToolbarEnabled: false,
              ),

              ///Front Layer
              SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Space
                    10.ph.spaceVertical,

                    /// App Bar
                    Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        /// Title
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          child: Center(
                            child: Text(
                              context.l10n?.tripDetails ?? "",
                              style: styleW600S20,
                            ),
                          ),
                        ),

                        /// Back Button
                        Positioned(
                          left: 0,
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => context.navigator.pop(true),
                              borderRadius: BorderRadius.circular(5),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: Constants.horizontalPadding,
                                  vertical: Constants.horizontalPadding * 0.4,
                                ),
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
                                          50.pw,
                                        ),
                                      ),
                                    ),

                                    /// Space
                                    Constants.isTablet ? 5.ph.spaceVertical : 22.ph.spaceVertical,

                                    ///Student List
                                    Expanded(
                                      child: RawScrollbar(
                                        controller: scrollController,
                                        thickness: Constants.isTablet ? 4.pw : 8.pw,
                                        interactive: true,
                                        thumbVisibility: true,
                                        trackColor: ColorRes.greyShade9,
                                        radius: Radius.circular(20.pw),
                                        child: Builder(
                                          builder: (context) {
                                            return CustomListView(
                                              itemCount: (routeData?.students ?? []).length + 1,
                                              controller: scrollController,
                                              separatorBuilder: (context, index) {
                                                return Container(
                                                  width: double.infinity,
                                                );
                                              },
                                              itemBuilder: (context, index) {
                                                if (routeData?.timeframe == 'pm') {
                                                  if (index == 0) {
                                                    // Show DestinationFlagWidget at the top
                                                    return DestinationFlagWidget(
                                                      student: (routeData?.students ?? [])[index],
                                                    );
                                                  } else {
                                                    final studentIndex = index - 1;
                                                    return TripDetailBottomSheetWidget(
                                                      index: studentIndex,
                                                      student: (routeData?.students ?? [])[studentIndex],
                                                      totalStudents: (routeData?.students ?? []).length,
                                                      onTapPickUp: () {
                                                        context.navigator.pushReplacementNamed(
                                                          TripTrackingScreen.routeName,
                                                          arguments: state.tripDetails,
                                                        );
                                                      },
                                                    );
                                                  }
                                                } else {
                                                  if (index < (routeData?.students ?? []).length) {
                                                    return TripDetailBottomSheetWidget(
                                                      index: index,
                                                      student: (routeData?.students ?? [])[index],
                                                      totalStudents: (routeData?.students ?? []).length,
                                                      onTapPickUp: () {
                                                        context.navigator.pushReplacementNamed(
                                                          TripTrackingScreen.routeName,
                                                          arguments: state.tripDetails,
                                                        );
                                                      },
                                                    );
                                                  } else {
                                                    // Show at the bottom
                                                    return DestinationFlagWidget(
                                                      student: (routeData?.students ?? [])[index - 1],
                                                    );
                                                  }
                                                }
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
              ),
            ],
          ),
        );
      },
    );
  }
}

class MarkerData {
  String id;
  LatLng position;
  String title;
  String snippet;

  MarkerData({
    required this.id,
    required this.position,
    required this.title,
    required this.snippet,
  });
}
