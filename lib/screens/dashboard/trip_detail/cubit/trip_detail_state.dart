part of 'trip_detail_cubit.dart';

class TripDetailState extends Equatable {
  const TripDetailState({
    this.loader = false,
    this.isScheduleScreen = false,
    this.isFinalDestinationSelected = false,
    this.timeframe = "",
    this.studentsList = const [],
  });

  final bool loader;
  final bool isScheduleScreen;
  final bool isFinalDestinationSelected;
  final String timeframe;
  final List<Students> studentsList;

  TripDetailState copyWith({
    bool? loader,
    bool? isScheduleScreen,
    bool? isFinalDestinationSelected,
    String? timeframe,
    List<Students>? studentsList,
  }) {
    return TripDetailState(
      loader: loader ?? this.loader,
      isScheduleScreen: isScheduleScreen ?? this.isScheduleScreen,
      isFinalDestinationSelected: isFinalDestinationSelected ?? this.isFinalDestinationSelected,
      studentsList: studentsList ?? this.studentsList,
      timeframe: timeframe ?? this.timeframe,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    isScheduleScreen,
    isFinalDestinationSelected,
    studentsList,
    timeframe,
  ];
}
