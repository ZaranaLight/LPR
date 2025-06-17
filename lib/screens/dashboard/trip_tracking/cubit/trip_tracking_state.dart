part of 'trip_tracking_cubit.dart';

class TripTrackingState extends Equatable {
  final bool isTimeStart;
  final List<TripStop> statusList;
  final int? showWaitPopupIndex;
  final bool loader;
  final bool isMapScreen;
  final List<googleMapsNavigator.NavigationWaypoint> waypoints;
  final bool isNavigationRunning;
  final googleMapsNavigator.NavInfo? navInfo;
  final String? navError;

  TripTrackingState({
    this.isTimeStart = false,
    List<TripStop>? statusList,
    List<googleMapsNavigator.NavigationWaypoint>? waypoints,
    this.showWaitPopupIndex,
    this.loader = false,
    this.isMapScreen = false,
    this.isNavigationRunning = false,
    this.navInfo,
    this.navError,
  }) : statusList = statusList ?? _defaultStops,
       waypoints = waypoints ?? [];

  static final List<TripStop> _defaultStops = [
    TripStop(
      name: "Leslie Alexander",
      address: "2464 Royal Ln. Mesa, New Jersey 45463",
      remainingSeconds: 420,
      status: 0,
      pickupTime: DateTime.now(),
      dropOffTime: DateTime.now().add(Duration(minutes: 10)),
    ),
    TripStop(
      name: "Cameron Williamson",
      address: "8502 Preston Rd. Inglewood, Maine 98380",
      remainingSeconds: 420,
      status: 0,
      pickupTime: DateTime.now(),
      dropOffTime: DateTime.now().add(Duration(minutes: 10)),
    ),
    TripStop(
      name: "Cody Fisher",
      address: "2972 Westheimer Rd. Santa Ana, Illinois 85486",
      remainingSeconds: 420,
      status: 0,
      pickupTime: DateTime.now(),
      dropOffTime: DateTime.now().add(Duration(minutes: 10)),
    ),
    TripStop(
      name: "Guy Hawkins",
      address: "8502 Preston Rd. Inglewood, Maine 98380",
      remainingSeconds: 60,
      status: 0,
      pickupTime: DateTime.now(),
      dropOffTime: DateTime.now().add(Duration(minutes: 10)),
    ),
  ];

  TripTrackingState copyWith({
    bool? isTimeStart,
    List<TripStop>? statusList,
    List<googleMapsNavigator.NavigationWaypoint>? waypoints,
    int? showWaitPopupIndex,
    bool? loader,
    bool? isMapScreen,
    bool? isNavigationRunning,
    googleMapsNavigator.NavInfo? navInfo,
    String? navError,
  }) {
    return TripTrackingState(
      isTimeStart: isTimeStart ?? this.isTimeStart,
      statusList: statusList ?? this.statusList,
      waypoints: waypoints ?? this.waypoints,
      showWaitPopupIndex: showWaitPopupIndex,
      loader: loader ?? this.loader,
      isMapScreen: isMapScreen ?? this.isMapScreen,
      isNavigationRunning: isNavigationRunning ?? this.isNavigationRunning,
      navInfo: navInfo ?? this.navInfo,
      navError: navError??this.navError,

    );
  }

  @override
  List<Object?> get props => [
    loader,
    isMapScreen,
    waypoints,
    isTimeStart,
    statusList,
    showWaitPopupIndex,
    isNavigationRunning,
    navInfo,
    navError,
  ];

  bool get isSuccessBtnEnable {
    return statusList.every((stop) => stop.status == 3 || stop.status == 4);
  }
}
