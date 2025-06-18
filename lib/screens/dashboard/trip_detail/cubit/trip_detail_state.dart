part of 'trip_detail_cubit.dart';

class TripDetailState extends Equatable {
  const TripDetailState({
    this.loader = false,
    this.isScheduleScreen = false,
    this.isNavigationRunning = false,
    this.navError,
  });

  final bool loader;
  final bool isScheduleScreen;
  final String? navError;
  final bool isNavigationRunning;

  TripDetailState copyWith({
    bool? loader,
    bool? isScheduleScreen,
    String? navError,
    bool? isNavigationRunning,
  }) {
    return TripDetailState(
      loader: loader ?? this.loader,
      isScheduleScreen: isScheduleScreen ?? this.isScheduleScreen,
      navError: navError ?? this.navError,
      isNavigationRunning: isNavigationRunning ?? this.isNavigationRunning,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    isScheduleScreen,
    navError,
  ];
}
