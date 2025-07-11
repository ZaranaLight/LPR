part of 'trip_tracking_cubit.dart';

class TripTrackingState extends Equatable {
  const TripTrackingState({
    this.studentsList = const [],
    this.loader = false,
    this.isMapScreen = false,
    this.tripDetails,
    this.markerDataList = const [],
  });

  final bool loader;
  final bool isMapScreen;
  final List<Student> studentsList;
  final TripDetailArgs? tripDetails;
  final List<MarkerData> markerDataList;

  TripTrackingState copyWith({
    List<Student>? studentsList,
    bool? loader,
    bool? isMapScreen,
    TripDetailArgs? tripDetails,
    List<MarkerData>? markerDataList,
  }) {
    return TripTrackingState(
      studentsList: studentsList ?? this.studentsList,
      loader: loader ?? this.loader,
      isMapScreen: isMapScreen ?? this.isMapScreen,
      tripDetails: tripDetails ?? this.tripDetails,
      markerDataList: markerDataList ?? this.markerDataList,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    isMapScreen,
    studentsList,
    tripDetails,
    markerDataList,
  ];

  bool get isSuccessBtnEnable {
    return tripDetails?.routeData.stops?.every(
          (stop) =>
              stop.stopStatus == 'Drop_off' || stop.stopStatus == 'No_show',
        ) ??
        false;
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

    if ((nextStop?.studentsList?.isNotEmpty ?? false) &&
        (nextStop?.studentsList?.first.studentName?.isNotEmpty ?? false)) {
      return nextStop?.studentsList?.first.studentName ?? '';
    } else if ((tripDetails?.routeData.students?.isNotEmpty ?? false) &&
        (tripDetails?.routeData.students?.first.institutionName?.isNotEmpty ??
            false)) {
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
    } else if (tripDetails?.routeData.students?.isNotEmpty ?? false) {
      return tripDetails?.routeData.students?.first.dropOffAddress ?? '';
    }
    return "";
  }

  bool get isTripCompleted {
    if (tripDetails?.routeData.timeframe == 'am') {
      int? pickedStopsCount = tripDetails?.routeData.stops
          ?.where((stop) => (stop.stopType != 'Dropoff'))
          .toList()
          .length;
      int? droppedStopsCount = tripDetails?.routeData.stops
          ?.where(
            (stop) =>
                stop.stopType == 'Dropoff' && stop.stopStatus == 'Finished',
          )
          .toList()
          .length;
      return pickedStopsCount == droppedStopsCount;
    } else {
      int? pickedStopsCount = tripDetails?.routeData.stops
          ?.where((stop) => (stop.stopType != 'Dropoff'))
          .toList()
          .length;
      int? droppedStopsCount = tripDetails?.routeData.stops
          ?.where(
            (stop) =>
                stop.stopType == 'Dropoff' && stop.stopStatus == 'Finished',
          )
          .toList()
          .length;
      return pickedStopsCount == droppedStopsCount;
    }
  }
}
