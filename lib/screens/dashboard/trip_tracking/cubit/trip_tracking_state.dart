part of 'trip_tracking_cubit.dart';

class TripTrackingState extends Equatable {
  final List<TripStop> statusList;
  final bool loader;
  final bool isMapScreen;

  TripTrackingState({
    List<TripStop>? statusList,
    this.loader = false,
    this.isMapScreen = false,
  }) : statusList = statusList ?? _defaultStops;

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
    List<TripStop>? statusList,
    bool? loader,
    bool? isMapScreen,
  }) {
    return TripTrackingState(
      statusList: statusList ?? this.statusList,
      loader: loader ?? this.loader,
      isMapScreen: isMapScreen ?? this.isMapScreen,
    );
  }

  @override
  List<Object?> get props => [loader, isMapScreen, statusList];

  bool get isSuccessBtnEnable {
    return statusList.every((stop) => stop.status == 3 || stop.status == 4);
  }
}
