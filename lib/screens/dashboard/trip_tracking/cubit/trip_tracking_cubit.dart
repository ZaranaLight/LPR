import 'package:lpr_driver/lpr_driver.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_navigation_flutter/google_navigation_flutter.dart'
    as googleMapsNavigator;

part 'trip_tracking_state.dart';

class TripTrackingCubit extends Cubit<TripTrackingState> {
  TripTrackingCubit() : super(TripTrackingState());

  final ScrollController scrollController = ScrollController();
  final pageFlipKey = GlobalKey<PageFlipBuilderState>();

  final Map<int, Timer> _timers = {};

  void refresh(TripTrackingState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void toggleTimeStart() {
    refresh(state.copyWith(isTimeStart: !state.isTimeStart));
  }

  void updateStatus(int index, int newStatus) {
    final updatedList = List<TripStop>.from(state.statusList);
    updatedList[index] = updatedList[index].copyWith(status: newStatus);
    refresh(state.copyWith(statusList: updatedList));
    refresh(state.copyWith(isTimeStart: true));
    startCountdown(index);
  }

  void updateStatusToNoShow(int index, int newStatus) {
    final updatedList = List<TripStop>.from(state.statusList);
    final current = updatedList[index];
    updatedList[index] = current.copyWith(status: newStatus);
    refresh(state.copyWith(statusList: updatedList));
  }

  void startCountdown(int index) {
    cancelCountdown(index);
    _timers[index] = Timer.periodic(const Duration(seconds: 1), (timer) {
      final updatedList = List<TripStop>.from(state.statusList);
      final stop = updatedList[index];
      final remaining = stop.remainingSeconds;
      if (remaining <= 1) {
        timer.cancel();
        _timers.remove(index);
        updatedList[index] = stop.copyWith(remainingSeconds: 0 /*, status: 4*/);
      } else {
        updatedList[index] = stop.copyWith(remainingSeconds: remaining - 1);
      }
      refresh(state.copyWith(statusList: updatedList));
    });
  }

  void cancelCountdown(int index) {
    _timers[index]?.cancel();
    _timers.remove(index);
  }

  String formatSeconds(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  void toggleNoShowPopup(int index) {
    final current = state.showWaitPopupIndex;
    refresh(
      state.copyWith(showWaitPopupIndex: current == index ? null : index),
    );
  }

  ///---------------------------map navigation---------------------------///

  //==========================
  flipView() {
    refresh(state.copyWith(isMapScreen: !state.isMapScreen));
  }

  googleMapsNavigator.GoogleNavigationViewController? _navigationViewController;
  StreamSubscription<googleMapsNavigator.NavInfoEvent>? _navInfoSubscription;

  googleMapsNavigator.NavInfo? navInfo;

  void onNavigationViewCreated(
    googleMapsNavigator.GoogleNavigationViewController controller,
  ) {
    _navigationViewController = controller;

    /// Automatically start navigation once the view is ready
    startNavigation();
  }

  Future<googleMapsNavigator.LatLng> getCurrentLocation() async {
    await checkLocationPermission(navigatorKey.currentState!.context);

    Position position = await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
    );

    return googleMapsNavigator.LatLng(
      latitude: position.latitude,
      longitude: position.longitude,
    );
  }

  Future<void> startNavigation() async {
    try {
      refresh(state.copyWith(loader: true, navError: null));

      final termsAccepted =
          await googleMapsNavigator.GoogleMapsNavigator.areTermsAccepted();
      if (!termsAccepted) {
        await googleMapsNavigator
            .GoogleMapsNavigator.showTermsAndConditionsDialog(
          'Impotent Note!',
          'LPR Driver',
        );
      }

      await googleMapsNavigator
          .GoogleMapsNavigator.initializeNavigationSession();
      _setupListeners();
      final userLocation = await getCurrentLocation();

      /// Simulate current location (optional for debug)
      await googleMapsNavigator.GoogleMapsNavigator.simulator.setUserLocation(
        userLocation,
      );

      final waypoints = [
        googleMapsNavigator.NavigationWaypoint.withLatLngTarget(
          title: 'Start Location',
          target: userLocation,
        ),
        googleMapsNavigator.NavigationWaypoint.withLatLngTarget(
          title: 'Simada Gam',
          target: LatLng(latitude: 21.2215, longitude: 72.9022),
        ),
        googleMapsNavigator.NavigationWaypoint.withLatLngTarget(
          title: 'Punagam',
          target: LatLng(latitude: 21.2099, longitude: 72.8795),
        ),
        googleMapsNavigator.NavigationWaypoint.withLatLngTarget(
          title: 'Puna Gam',
          target: LatLng(latitude: 21.2100, longitude: 72.8720),
        ),
        googleMapsNavigator.NavigationWaypoint.withLatLngTarget(
          title: 'Varachha',
          target: LatLng(latitude: 21.2160, longitude: 72.8500),
        ),
        googleMapsNavigator.NavigationWaypoint.withLatLngTarget(
          title: 'Katargam',
          target: LatLng(latitude: 21.2364, longitude: 72.8641),
        ),
      ];

      final destinations = googleMapsNavigator.Destinations(
        routingOptions: googleMapsNavigator.RoutingOptions(
          routingStrategy:
              googleMapsNavigator.NavigationRoutingStrategy.defaultBest,
          targetDistanceMeters: [
            100,
            100,
            100,
          ], // Distance threshold for each waypoint
        ),
        waypoints: waypoints,
        displayOptions: googleMapsNavigator.NavigationDisplayOptions(
          showDestinationMarkers: true,
          showStopSigns: true,
          showTrafficLights: true,
        ),
      );

      final status = await googleMapsNavigator
          .GoogleMapsNavigator.setDestinations(destinations);

      if (status == googleMapsNavigator.NavigationRouteStatus.statusOk) {
        await googleMapsNavigator.GoogleMapsNavigator.startGuidance();

        _setupListeners();

        // Add custom markers if needed (optional)
        await _addCustomMarkers(waypoints);

        refresh(
          state.copyWith(
            loader: false,
            isNavigationRunning: true,
            waypoints: waypoints,
          ),
        );

        // await GoogleMapsNavigator.simulator
        //     .simulateLocationsAlongExistingRoute();
        await _navigationViewController?.followMyLocation(
          googleMapsNavigator.CameraPerspective.tilted,
        );
        // Set appropriate zoom level to show markers

        refresh(state.copyWith(isNavigationRunning: false, loader: false));
      } else {
        refresh(
          state.copyWith(
            loader: false,
            navError: 'Failed to start navigation: Route Status is not OK.',
          ),
        );
      }
    } catch (e) {
      refresh(
        state.copyWith(
          loader: false,
          navError: 'Navigation Error: ${e.toString()}',
        ),
      );
    }
  }

  // Optional: Add custom markers with more control
  Future<void> _addCustomMarkers(
    List<googleMapsNavigator.NavigationWaypoint> waypoints,
  ) async {
    try {
      for (int i = 0; i < waypoints.length; i++) {
        final waypoint = waypoints[i];

        // You can add custom markers here if the default ones aren't sufficient
        // Note: This depends on the specific API methods available in your version
        // Check the package documentation for marker customization options

        await _navigationViewController?.addMarkers([
          googleMapsNavigator.MarkerOptions(
            zIndex: i + 1,
            position: waypoint.target!,
            infoWindow: googleMapsNavigator.InfoWindow(
              title: waypoint.title ?? 'Waypoint ${i + 1}',
              snippet:
                  'Lat: ${waypoint.target!.latitude.toStringAsFixed(4)}, '
                  'Lng: ${waypoint.target!.longitude.toStringAsFixed(4)}',
            ),
          ),
        ]);
      }
    } catch (e) {
      // Handle marker addition errors
      print('Error adding custom markers: $e');
    }
  }

  // Method to clear custom markers if needed
  Future<void> clearCustomMarkers() async {
    try {
      await _navigationViewController?.clearMarkers();
    } catch (e) {
      print('Error clearing markers: $e');
    }
  }

  Future<void> stopNavigation() async {
    _clearListeners();
    _navInfoSubscription =
        googleMapsNavigator.GoogleMapsNavigator.setNavInfoListener((
          googleMapsNavigator.NavInfoEvent event,
        ) {
          refresh(state.copyWith(navInfo: event.navInfo));
        }, numNextStepsToPreview: 100);
    await googleMapsNavigator.GoogleMapsNavigator.cleanup();
    refresh(state.copyWith(isNavigationRunning: false, navInfo: null));
  }

  void _setupListeners() {
    _clearListeners();
    _navInfoSubscription =
        googleMapsNavigator.GoogleMapsNavigator.setNavInfoListener((
          googleMapsNavigator.NavInfoEvent event,
        ) {
          refresh(state.copyWith(navInfo: event.navInfo));
        }, numNextStepsToPreview: 100);
  }

  void _clearListeners() {
    _navInfoSubscription?.cancel();
    _navInfoSubscription = null;
  }

  @override
  Future<void> close() {
    _timers.forEach((_, timer) => timer.cancel());
    _clearListeners();
    if (state.isNavigationRunning) {
      googleMapsNavigator.GoogleMapsNavigator.cleanup();
    }
    return super.close();
  }
}
