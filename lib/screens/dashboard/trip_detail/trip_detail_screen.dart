import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/trip_detail/model/trip_detail_args.dart';
import 'package:lpr_driver/screens/dashboard/trip_detail/widget/destination_flag_widget.dart';

class TripDetailScreen extends StatefulWidget {
  const TripDetailScreen({super.key});

  static const routeName = "trip_detail";

  static Widget builder(BuildContext context) {
    final argsModel = context.args is TripDetailArgs
        ? context.args as TripDetailArgs
        : null;

    return BlocProvider<TripDetailCubit>(
      create: (c) => TripDetailCubit(argsModel),
      child: TripDetailScreen(),
    );
  }

  @override
  State<TripDetailScreen> createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends State<TripDetailScreen> {
  GoogleNavigationViewController? _navigationViewController;

  @override
  void initState() {
    super.initState();
    _addAllMarkers();
    _setupInitialCamera();
  }

  @override
  void dispose() {
    try {
      _navigationViewController?.clear();
      GoogleMapsNavigator.cleanup();
    } catch (e) {
      debugPrint(e.toString());
    }
    super.dispose();
  }

  // Your list of markers data
  final List<MarkerData> _markerDataList = [
    MarkerData(
      id: 'marker1',
      position: LatLng(latitude: 21.2215, longitude: 72.9022),
      title: 'Start Location',
      snippet: 'City by the Bay',
    ),
    MarkerData(
      id: 'marker2',
      position: LatLng(latitude: 21.2099, longitude: 72.8795),
      title: 'Punagam',
      snippet: 'Punagam',
    ),
    MarkerData(
      id: 'marker3',
      position: LatLng(latitude: 21.2100, longitude: 72.8720),
      title: 'Varachha',
      snippet: 'Varachha',
    ),
    MarkerData(
      id: 'marker4',
      position: LatLng(latitude: 21.2364, longitude: 72.8641),
      title: 'Katargam',
      snippet: 'Katargam',
    ),
  ];

  void _onViewCreated(GoogleNavigationViewController controller) {
    _navigationViewController = controller;
    controller.setMyLocationEnabled(true);
    setState(() {
      _addAllMarkers();
      _setupInitialCamera();
    });
  }

  // Add all markers to the map
  void _addAllMarkers() async {
    if (_navigationViewController == null) return;

    try {
      for (MarkerData markerData in _markerDataList) {
        await _navigationViewController?.addMarkers([
          MarkerOptions(
            position: markerData.position,
            rotation: 2.0,
            infoWindow: InfoWindow(
              title: markerData.title,
              snippet: markerData.snippet,
            ),
            // Customize marker appearance
            consumeTapEvents: false,
            draggable: true,
            zIndex: 12.5,
            // Set to true if you want draggable markers
            flat: false,
            visible: true,
          ),
        ]);
      }
    } catch (e) {
      showErrorMsg(e.toString());
    }
  }

  // Setup initial camera position
  void _setupInitialCamera() async {
    if (_navigationViewController == null || _markerDataList.isEmpty) return;

    try {
      await _navigationViewController?.moveCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            zoom: 12.5, // 👈 VERY CLOSE ZOOM
            target: _markerDataList.first.position,
            tilt: 45.0, // optional: for a 3D effect
            bearing: 0.0,
          ),
        ),
      );
    } catch (e) {
      showErrorMsg(e.toString());
    }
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
                /// Map Screen
                GoogleMapsNavigationView(
                  onViewCreated: _onViewCreated,
                  initialCameraPosition: CameraPosition(
                    target: LatLng(
                      latitude: GlobalData.latitude,
                      longitude: GlobalData.longitude,
                    ),
                  ),
                  initialMapType: MapType.terrain,
                  initialNavigationUIEnabledPreference:
                      NavigationUIEnabledPreference.disabled,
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
                                onTap: context.navigator.pop,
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
                            return BlocBuilder<
                              TripDetailCubit,
                              TripDetailState
                            >(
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

                                      ///Student List
                                      Expanded(
                                        child: RawScrollbar(
                                          controller: scrollController,
                                          thickness: Constants.isTablet
                                              ? 4.pw
                                              : 8.pw,
                                          interactive: true,
                                          thumbVisibility: true,
                                          trackColor: ColorRes.greyShade9,
                                          radius: Radius.circular(20.pw),
                                          child: Builder(
                                            builder: (context) {
                                              return CustomListView(
                                                itemCount:
                                                    state.studentsList.length +
                                                    1,
                                                controller: scrollController,
                                                separatorBuilder:
                                                    (context, index) {
                                                      return Container(
                                                        width: double.infinity,
                                                      );
                                                    },
                                                itemBuilder: (context, index) {
                                                  if (state
                                                      .isFinalDestinationSelected) {
                                                    if (index == 0) {
                                                      // Show DestinationFlagWidget at the top
                                                      return DestinationFlagWidget(
                                                        students: state
                                                            .studentsList[index],
                                                      );
                                                    } else {
                                                      final studentIndex =
                                                          index - 1;
                                                      return TripDetailBottomSheetWidget(
                                                        index: studentIndex,
                                                        student: state
                                                            .studentsList[studentIndex],
                                                        totalStudents: state
                                                            .studentsList
                                                            .length,
                                                        onTapPickUp: () {
                                                          context.navigator
                                                              .pushReplacementNamed(
                                                                TripTrackingScreen
                                                                    .routeName,
                                                              );
                                                        },
                                                      );
                                                    }
                                                  } else {
                                                    if (index <
                                                        state
                                                            .studentsList
                                                            .length) {
                                                      return TripDetailBottomSheetWidget(
                                                        index: index,
                                                        student: state
                                                            .studentsList[index],
                                                        totalStudents: state
                                                            .studentsList
                                                            .length,
                                                        onTapPickUp: () {
                                                          context.navigator
                                                              .pushReplacementNamed(
                                                                TripTrackingScreen
                                                                    .routeName,
                                                              );
                                                        },
                                                      );
                                                    } else {
                                                      // Show at the bottom
                                                      return DestinationFlagWidget(
                                                        students: state
                                                            .studentsList[index - 1],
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
