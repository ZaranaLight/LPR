part of 'trip_detail_cubit.dart';

class TripDetailState extends Equatable {
  TripDetailState({
    this.loader = false,
    this.selectedIndex = 0,
    this.isScheduleScreen = false,
    this.isNavigationRunning = false,
    this.navError,
  });

  final bool loader;
  final int selectedIndex;
  final bool isScheduleScreen;
  final String? navError;
  final bool isNavigationRunning;

  TripDetailState copyWith({
    bool? loader,
    int? selectedIndex,
    bool? isScheduleScreen,
    String? navError,
    bool? isNavigationRunning,
  }) {
    return TripDetailState(
      loader: loader ?? this.loader,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isScheduleScreen: isScheduleScreen ?? this.isScheduleScreen,
      navError: navError ?? this.navError,
      isNavigationRunning: isNavigationRunning ?? this.isNavigationRunning,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    selectedIndex,
    isScheduleScreen,
    navError,
  ];
}
