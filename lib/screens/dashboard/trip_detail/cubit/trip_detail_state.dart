part of 'trip_detail_cubit.dart';

class TripDetailState extends Equatable {
  TripDetailState({
    List<MarkerData>? markers,
    this.loader = false,
    this.selectedIndex = 0,
    this.isScheduleScreen = false,
    this.isNavigationRunning = false,
    this.navError,
  }) : markersList = markers ?? _markerDataList;

  final bool loader;
  final int selectedIndex;
  final bool isScheduleScreen;
  final String? navError;
  final bool isNavigationRunning;
  final List<MarkerData> markersList;

  static final List<MarkerData> _markerDataList = [
    MarkerData(
      id: 'marker1',
      position: LatLng(latitude: 21.2215, longitude: 72.9022),
      title: 'Start Location',
      snippet: 'City by the Bay',
    ),
    MarkerData(
      id: 'marker2',
      position: LatLng(latitude: 21.2099, longitude: 72.8795),
      title: 'Punagam',
      snippet: 'Punagam',
    ),
    MarkerData(
      id: 'marker3',
      position: LatLng(latitude: 21.2100, longitude: 72.8720),
      title: 'Varachha',
      snippet: 'Varachha',
    ),
    MarkerData(
      id: 'marker4',
      position: LatLng(latitude: 21.2364, longitude: 72.8641),
      title: 'Katargam',
      snippet: 'Katargam',
    ),
  ];

  TripDetailState copyWith({
    List<MarkerData>? markers,
    bool? loader,
    int? selectedIndex,
    bool? isScheduleScreen,
    String? navError,
    bool? isNavigationRunning,
  }) {
    return TripDetailState(
      markers: markers ?? this.markersList,
      loader: loader ?? this.loader,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isScheduleScreen: isScheduleScreen ?? this.isScheduleScreen,
      navError: navError ?? this.navError,
      isNavigationRunning: isNavigationRunning ?? this.isNavigationRunning,
    );
  }

  @override
  List<Object?> get props => [
    markersList,
    loader,
    selectedIndex,
    isScheduleScreen,
    navError,
  ];
}
