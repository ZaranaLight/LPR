import 'package:lpr_driver/lpr_driver.dart';
import 'package:geolocator/geolocator.dart';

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

  flipView() {
    refresh(state.copyWith(isMapScreen: !state.isMapScreen));
  }

  ///
  GoogleNavigationViewController? _navigationViewController;
  StreamSubscription<NavInfoEvent>? _navInfoSubscription;

  NavInfo? navInfo;

  void onNavigationViewCreated(GoogleNavigationViewController controller) {
    _navigationViewController = controller;

    /// Automatically start navigation once the view is ready
    startNavigation();
  }

  Future<LatLng> getCurrentLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
    }

    Position position = await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
    );

    return LatLng(latitude: position.latitude, longitude: position.longitude);
  }

  Future<void> startNavigation() async {
    try {
      refresh(state.copyWith(loader: true, navError: null));

      final termsAccepted = await GoogleMapsNavigator.areTermsAccepted();
      if (!termsAccepted) {
        await GoogleMapsNavigator.showTermsAndConditionsDialog(
          'test_title',
          'test_company_name',
        );
      }

      await GoogleMapsNavigator.initializeNavigationSession();
      _setupListeners();
      final userLocation = await getCurrentLocation();

      /// Simulate current location (optional for debug)
      await GoogleMapsNavigator.simulator.setUserLocation(userLocation);

      final waypoints = [
        NavigationWaypoint.withLatLngTarget(title: '1', target: userLocation),
        NavigationWaypoint.withLatLngTarget(
          title: '2',
          target: LatLng(latitude: 21.2084, longitude: 72.8758),
        ),
        NavigationWaypoint.withLatLngTarget(
          title: '3',
          target: LatLng(latitude: 21.2515, longitude: 72.9996),
        ),
        NavigationWaypoint.withLatLngTarget(
          title: '4',
          target: LatLng(latitude: 21.1954, longitude: 72.8669),
        ),
      ];

      final destinations = Destinations(
        routingOptions: RoutingOptions(),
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
        _setupListeners();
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
          CameraPerspective.tilted,
        );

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

  Future<void> stopNavigation() async {
    _clearListeners();
    await GoogleMapsNavigator.cleanup();
    refresh(state.copyWith(isNavigationRunning: false, navInfo: null));
  }

  void _setupListeners() {
    _clearListeners();
    _navInfoSubscription = GoogleMapsNavigator.setNavInfoListener((
      NavInfoEvent event,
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
      GoogleMapsNavigator.cleanup();
    }
    return super.close();
  }
}
