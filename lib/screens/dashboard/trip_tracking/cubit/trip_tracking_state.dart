part of 'trip_tracking_cubit.dart';

class TripTrackingState extends Equatable {
  const TripTrackingState({
    this.studentsList = const [],
    this.loader = false,
    this.tripDetails,
    this.markerDataList = const [],
    this.pageIndex = 0,
    this.nextStopRemainingTime = 0.0,
    this.nextStopRemainingDistance = 0.0,
  });

  final bool loader;
  final List<Student> studentsList;
  final TripDetailArgs? tripDetails;
  final List<MarkerData> markerDataList;
  final int pageIndex;
  final double nextStopRemainingTime;
  final double nextStopRemainingDistance;

  TripTrackingState copyWith({
    List<Student>? studentsList,
    bool? loader,
    TripDetailArgs? tripDetails,
    List<MarkerData>? markerDataList,
    int? pageIndex,
    double? nextStopRemainingTime,
    double? nextStopRemainingDistance,
  }) {
    return TripTrackingState(
      studentsList: studentsList ?? this.studentsList,
      loader: loader ?? this.loader,
      tripDetails: tripDetails ?? this.tripDetails,
      markerDataList: markerDataList ?? this.markerDataList,
      pageIndex: pageIndex ?? this.pageIndex,
      nextStopRemainingTime: nextStopRemainingTime ?? this.nextStopRemainingTime,
      nextStopRemainingDistance: nextStopRemainingDistance ?? this.nextStopRemainingDistance,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    studentsList,
    tripDetails,
    markerDataList,
    pageIndex,
    nextStopRemainingTime,
    nextStopRemainingDistance,
  ];

  bool get isTripCompleted {
    return tripDetails?.routeData.stops?.where((stop) => stop.stopType == 'Dropoff' && stop.stopStatus != 'Finished').isEmpty ?? false;
  }

  String get nextStopName {
    Stop? nextStop;

    if (tripDetails?.routeData.timeframe == 'am') {
      nextStop = tripDetails?.routeData.stops?.firstWhereOrNull(
        (stop) => stop.stopType == 'Pickup' && stop.stopStatus != 'Finished',
      );
    } else {
      nextStop = tripDetails?.routeData.stops?.firstWhereOrNull(
        (stop) => stop.stopType == 'Dropoff' && stop.stopStatus != 'Finished',
      );
    }

    if ((nextStop?.studentsList?.isNotEmpty ?? false) && (nextStop?.studentsList?.first.studentName?.isNotEmpty ?? false)) {
      return nextStop?.studentsList?.first.studentName ?? '';
    } else if ((tripDetails?.routeData.students?.isNotEmpty ?? false) && (tripDetails?.routeData.students?.first.institutionName?.isNotEmpty ?? false) && tripDetails?.routeData.timeframe == 'am') {
      return tripDetails?.routeData.students?.first.institutionName ?? '';
    }

    return "";
  }

  String get nextStopAddress {
    Stop? nextStop;

    if (tripDetails?.routeData.timeframe == 'am') {
      nextStop = tripDetails?.routeData.stops?.firstWhereOrNull(
        (stop) => stop.stopType == 'Pickup' && stop.stopStatus != 'Finished',
      );
    } else {
      nextStop = tripDetails?.routeData.stops?.firstWhereOrNull(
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
