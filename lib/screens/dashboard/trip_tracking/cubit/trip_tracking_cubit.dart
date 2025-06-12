import 'package:lpr_driver/lpr_driver.dart';

part 'trip_tracking_state.dart';

class TripTrackingCubit extends Cubit<TripTrackingState> {
  TripTrackingCubit() : super(TripTrackingState()) {
    startNavigation();
  }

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

  clickOnSwipeTap() {
    refresh(state.copyWith(isMapScreen: !state.isMapScreen));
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

  @override
  Future<void> close() {
    _timers.forEach((_, timer) => timer.cancel());
    return super.close();
  }

  void toggleNoShowPopup(int index) {
    final current = state.showWaitPopupIndex;
    refresh(
      state.copyWith(showWaitPopupIndex: current == index ? null : index),
    );
  }

  // ======map=========
  late final GoogleNavigationViewController _navigationViewController;
  StreamSubscription<NavInfoEvent>? _navInfoSubscription;
  NavInfo? _navInfo;

  // ignore: use_setters_to_change_properties
  Future<void> onViewCreated(GoogleNavigationViewController controller) async {
    _navigationViewController = controller;
  }

  void _clearListeners() {
    _navInfoSubscription?.cancel();
    _navInfoSubscription = null;
  }

  void _onNavInfoEvent(NavInfoEvent event) {
    _navInfo = event.navInfo;

    ///create variable in  state to hold navInfo
    refresh(state);
  }

  Future<void> _setupListeners() async {
    // Clear old listeners to make sure we subscribe to each event only once.
    _clearListeners();

    // Initialize the Turn-by-turn nav info listener with max number of steps
    // to preview.
    _navInfoSubscription = GoogleMapsNavigator.setNavInfoListener(
      _onNavInfoEvent,
      numNextStepsToPreview: 100,
    );
  }

  Future<void> startNavigation() async {
    // _showMessage('Starting navigation.');
    if (!await GoogleMapsNavigator.areTermsAccepted()) {
      await GoogleMapsNavigator.showTermsAndConditionsDialog(
        'test_title',
        'test_company_name',
      );
    }

    await GoogleMapsNavigator.initializeNavigationSession();
    await _setupListeners();

    /// Simulate location.
    await GoogleMapsNavigator.simulator.setUserLocation(
      const LatLng(latitude: 37.528560, longitude: -122.361996),
    );

    final Destinations msg = Destinations(
      waypoints: <NavigationWaypoint>[
        NavigationWaypoint.withLatLngTarget(
          title: 'Grace Cathedral',
          target: const LatLng(latitude: 37.791957, longitude: -122.412529),
        ),
      ],
      displayOptions: NavigationDisplayOptions(showDestinationMarkers: false),
    );

    final NavigationRouteStatus status =
        await GoogleMapsNavigator.setDestinations(msg);

    if (status == NavigationRouteStatus.statusOk) {
      await GoogleMapsNavigator.startGuidance();
      await GoogleMapsNavigator.simulator.simulateLocationsAlongExistingRoute();
      await _navigationViewController.followMyLocation(
        CameraPerspective.tilted,
      );

      // _hideMessage();
      // setState(() {
      //   _navigationRunning = true;
      // });
    } else {
      // _showMessage('Starting navigation failed.');
      // setState(() {});
    }
  }
}
