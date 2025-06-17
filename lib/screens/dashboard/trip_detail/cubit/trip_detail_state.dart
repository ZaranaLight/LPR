part of 'trip_detail_cubit.dart';

class TripDetailState extends Equatable {
    const TripDetailState({
    this.loader = false,
    this.selectedIndex = 0,
    this.isScheduleScreen = false,
    this.isNavigationRunning = false,
    this.navError,
      this.markers = const [],
  })  ;


  final bool loader;
  final int selectedIndex;
  final bool isScheduleScreen;
  final String? navError;
  final bool isNavigationRunning;
    final List<Marker> markers;
  TripDetailState copyWith({
    List<Marker>? markers,
    bool? loader,
    int? selectedIndex,
    bool? isScheduleScreen,
    String? navError,
    bool? isNavigationRunning,

  }) {
    return TripDetailState(
      markers: markers ?? this.markers,
      loader: loader ?? this.loader,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isScheduleScreen: isScheduleScreen ?? this.isScheduleScreen,
      navError: navError??this.navError,
      isNavigationRunning: isNavigationRunning ?? this.isNavigationRunning,
    );
  }

  @override
  List<Object?> get props => [  markers,loader, selectedIndex, isScheduleScreen,navError];
}
