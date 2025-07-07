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
    return tripDetails?.routeData.stops?.every((stop) => stop.stopStatus == 'DROP_OFF' || stop.stopStatus == 'NO_SHOW') ?? false;
  }
}
