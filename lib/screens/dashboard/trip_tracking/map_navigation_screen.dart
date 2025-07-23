import 'package:lpr_driver/lpr_driver.dart';

class MapNavigationScreen extends StatefulWidget {
  // final List<MarkerData> markersList;
  // final int? routeId;
  final BuildContext parentContext;


  const MapNavigationScreen({
    super.key,
    required this.parentContext,
    // required this.markersList,
    // this.routeId,
  });

  @override
  State<MapNavigationScreen> createState() => _MapNavigationScreenState();
}

class _MapNavigationScreenState extends State<MapNavigationScreen> {

  /*GoogleNavigationViewController? navigationViewController;
  bool navigationSessionInitialized = false;

  // Add all markers to the map
  Future<void> addCustomMarkers(List<NavigationWaypoint> waypoints) async {
    try {
      for (int i = 0; i < waypoints.length; i++) {
        final waypoint = waypoints[i];

        // You can add custom markers here if the default ones aren't sufficient
        // Note: This depends on the specific API methods available in your version
        // Check the package documentation for marker customization options

        await navigationViewController?.addMarkers([
          MarkerOptions(
            zIndex: i + 1,
            position: waypoint.target!,
            infoWindow: InfoWindow(
              title: waypoint.title,
              snippet: 'Lat: ${waypoint.target!.latitude.toStringAsFixed(4)}, Lng: ${waypoint.target!.longitude.toStringAsFixed(4)}',
            ),
          ),
        ]);
      }
    } catch (e) {
      // Handle marker addition errors
      showErrorMsg(e.toString());
    }
  }

  Future<void> startNavigation() async {
    try {
      final termsAccepted = await GoogleMapsNavigator.areTermsAccepted();
      if (!termsAccepted) {
        await GoogleMapsNavigator.showTermsAndConditionsDialog(
          'Impotent Note!',
          'LPR Driver',
        );
      }

      await GoogleMapsNavigator.initializeNavigationSession();
      final userLocation = await getCurrentLocation();

      /// Simulate current location (optional for debug)
      await GoogleMapsNavigator.simulator.setUserLocation(userLocation);

      final waypoints = [
        NavigationWaypoint.withLatLngTarget(
          title: 'Start Location',
          target: userLocation,
        ),
        // NavigationWaypoint.withLatLngTarget(
        //   title: 'Simada Gam',
        //   target: LatLng(latitude: 21.2215, longitude: 72.9022),
        // ),
        // NavigationWaypoint.withLatLngTarget(
        //   title: 'Punagam',
        //   target: LatLng(latitude: 21.2099, longitude: 72.8795),
        // ),
        // NavigationWaypoint.withLatLngTarget(
        //   title: 'Puna Gam',
        //   target: LatLng(latitude: 21.2100, longitude: 72.8720),
        // ),
        // NavigationWaypoint.withLatLngTarget(
        //   title: 'Varachha',
        //   target: LatLng(latitude: 21.2160, longitude: 72.8500),
        // ),
        // NavigationWaypoint.withLatLngTarget(
        //   title: 'Katargam',
        //   target: LatLng(latitude: 21.2364, longitude: 72.8641),
        // ),
      ];

      for(var markerData in widget.markersList) {
        waypoints.add(NavigationWaypoint.withLatLngTarget(
          title: markerData.title,
          target: markerData.position,
        ));
      }

      final destinations = Destinations(
        routingOptions: RoutingOptions(
          routingStrategy: NavigationRoutingStrategy.defaultBest,
          targetDistanceMeters: [
            100,
            100,
            100,
          ], // Distance threshold for each waypoint
        ),
        waypoints: waypoints,
        displayOptions: NavigationDisplayOptions(
          showDestinationMarkers: true,
          showStopSigns: true,
          showTrafficLights: true,
        ),
      );

      final status = await GoogleMapsNavigator.setDestinations(destinations);

      if (status == NavigationRouteStatus.statusOk) {
        await GoogleMapsNavigator.startGuidance();

        // Add custom markers if needed (optional)
        await addCustomMarkers(waypoints);

        // await GoogleMapsNavigator.simulator
        //     .simulateLocationsAlongExistingRoute();
        await navigationViewController?.followMyLocation(
          CameraPerspective.tilted,
        );
        // Set appropriate zoom level to show markers
      } else {
        showErrorMsg("Failed to start navigation: Route Status is not OK.");
      }
    } catch (exception, stack) {
      showCatchToast(exception.toString(), exception, stack);
    }
    navigationSessionInitialized = true;
    refreshPage();
  }

  Future<void> onViewCreated(GoogleNavigationViewController controller) async {
    navigationViewController = controller;
    controller.setMyLocationEnabled(true);
  }

  void refreshPage() {
    if (mounted) {
      setState(() {});
    }
  }*/

  /*@override
  void initState() {
    // startNavigation();
    super.initState();
  }

  @override
  void dispose() {
    try{
      navigationViewController?.clear();
      GoogleMapsNavigator.isInitialized().then((value){
        GoogleMapsNavigator.cleanup();
      });
    }catch(e){
      debugPrint(e.toString());
    }
    super.dispose();
  }*/

  @override
  Widget build(BuildContext context) {
    final context = widget.parentContext;
    return BlocBuilder<TripTrackingCubit, TripTrackingState>(
      bloc: context.read<TripTrackingCubit>(),
      builder: (context, state) => Scaffold(
        body: BlocSelector<TripTrackingCubit, TripTrackingState, bool>(
          selector: (state) => state.navigationSessionInitialized,
          builder: (context, state) => StackedLoader(
            loading: !state,
            child: GoogleMapsNavigationView(
              onViewCreated: context.read<TripTrackingCubit>().onViewCreated,
              initialNavigationUIEnabledPreference: NavigationUIEnabledPreference.disabled,
              initialCameraPosition: CameraPosition(
                zoom: 14,
                target: LatLng(
                  latitude: GlobalData.latitude,
                  longitude: GlobalData.longitude,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
