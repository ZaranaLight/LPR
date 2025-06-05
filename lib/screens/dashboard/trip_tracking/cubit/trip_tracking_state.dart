part of 'trip_tracking_cubit.dart';

class TripTrackingState extends Equatable {
  final bool isTimeStart;
  final List<TripStop> statusList;
  final int? showWaitPopupIndex;
  final bool loader;

  TripTrackingState({
    this.isTimeStart = false,
    List<TripStop>? statusList,
    this.showWaitPopupIndex,
    this.loader = false,
  }) : statusList =
           statusList ??
           [
             TripStop(
               name: "Leslie Alexander",
               address: "2464 Royal Ln. Mesa, New Jersey 45463",
               remainingSeconds: 420,
               // 7 minutes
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
    int? showWaitPopupIndex,
    bool? loader,
  }) {
    return TripTrackingState(
      isTimeStart: isTimeStart ?? this.isTimeStart,
      statusList: statusList ?? this.statusList,
      showWaitPopupIndex: showWaitPopupIndex,
      loader: loader ?? this.loader,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    isTimeStart,
    statusList,
    showWaitPopupIndex,
  ];
}
