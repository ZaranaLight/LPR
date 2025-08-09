part of 'trip_tracking_cubit.dart';

class TripTrackingState extends Equatable {
  const TripTrackingState({
    this.studentsList = const [],
    this.loader = false,
    this.tripDetails,
    this.stopsList = const [],
    this.markerDataList = const [],
    this.pageIndex = 0,
    this.nextStopRemainingTime = 0.0,
    this.nextStopRemainingDistance = 0.0,
    this.navigationSessionInitialized = false,
  });

  final bool loader;
  final List<Student> studentsList;
  final TripDetailArgs? tripDetails;
  final List<Stop> stopsList;
  final List<MarkerData> markerDataList;
  final int pageIndex;
  final double nextStopRemainingTime;
  final double nextStopRemainingDistance;
  final bool navigationSessionInitialized;

  TripTrackingState copyWith({
    List<Student>? studentsList,
    bool? loader,
    TripDetailArgs? tripDetails,
    List<Stop>? stopsList,
    List<MarkerData>? markerDataList,
    int? pageIndex,
    double? nextStopRemainingTime,
    double? nextStopRemainingDistance,
    bool? navigationSessionInitialized,
  }) {
    return TripTrackingState(
      studentsList: studentsList ?? this.studentsList,
      loader: loader ?? this.loader,
      tripDetails: tripDetails ?? this.tripDetails,
      stopsList: stopsList ?? this.stopsList,
      markerDataList: markerDataList ?? this.markerDataList,
      pageIndex: pageIndex ?? this.pageIndex,
      nextStopRemainingTime: nextStopRemainingTime ?? this.nextStopRemainingTime,
      nextStopRemainingDistance: nextStopRemainingDistance ?? this.nextStopRemainingDistance,
      navigationSessionInitialized: navigationSessionInitialized ?? this.navigationSessionInitialized,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    studentsList,
    tripDetails,
    stopsList,
    markerDataList,
    pageIndex,
    nextStopRemainingTime,
    nextStopRemainingDistance,
    navigationSessionInitialized,
  ];

  bool get isTripCompleted {
    return !stopsList.any((stop) => stop.studentsList?.any((student) => student.studentTripStatusId == 1) ?? false);
  }

  String get nextStopName {
    Stop? nextStop;

    if (tripDetails?.routeData.timeframe == 'am') {
      nextStop = stopsList.firstWhereOrNull(
        (stop) => stop.stopType == 'Pickup' && stop.stopStatus != 'Finished',
      );
    } else {
      nextStop = stopsList.firstWhereOrNull(
        (stop) => stop.stopType == 'Dropoff' && stop.stopStatus != 'Finished',
      );
    }

    String name = '--';
    if(nextStop?.studentsList?.isNotEmpty ?? false) {
      name = nextStop?.studentsList?.firstWhereOrNull((student) => student.studentTripStatusId == 1)?.studentName ?? '--';
    } else if ((tripDetails?.routeData.students?.first.institutionName?.isNotEmpty ?? false)
        && tripDetails?.routeData.timeframe == 'am') {
      name = tripDetails?.routeData.students?.first.institutionName ?? '--';
    }

    return name;
  }

  String get nextStopAddress {
    Stop? nextStop;

    if (tripDetails?.routeData.timeframe == 'am') {
      nextStop = stopsList.firstWhereOrNull(
        (stop) => stop.stopType == 'Pickup' && stop.stopStatus != 'Finished',
      );
    } else {
      nextStop = stopsList.firstWhereOrNull(
        (stop) => stop.stopType == 'Dropoff' && stop.stopStatus != 'Finished',
      );
    }

    if (nextStop?.location?.address?.isNotEmpty ?? false) {
      return nextStop?.location?.address ?? "";
    } else if ((tripDetails?.routeData.students?.isNotEmpty ?? false) && tripDetails?.routeData.timeframe == 'am') {
      return tripDetails?.routeData.students?.first.dropOffAddress ?? '';
    }

    return "";
  }

  String get nextStopEstimatedTime {
    /// Calculate the estimated time for the next stop in sec to min
    if (nextStopRemainingTime > 0) {
      int minutes = (nextStopRemainingTime / 60).floor();
      int seconds = (nextStopRemainingTime % 60).round();
      if(minutes > 0) {
        if(seconds > 30) {
          minutes += 1;
        }
        return '$minutes min';
      }
      return '$seconds sec';
    }
    return '0 sec';
  }

  String get nextStopEstimatedDistance {
    /// Calculate the estimated distance for the next stop in meters to km
    if (nextStopRemainingDistance > 0) {
      double km = nextStopRemainingDistance / 1000;
      if (km < 1) {
        return '${nextStopRemainingDistance.toStringAsFixed(1)} m';
      }
      return '${km.toStringAsFixed(1)} km';
    }

    return '0 m';
  }
}
