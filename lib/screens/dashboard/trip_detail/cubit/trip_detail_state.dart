part of 'trip_detail_cubit.dart';

class TripDetailState extends Equatable {
  const TripDetailState({
    this.loader = false,
    this.isScheduleScreen = false,
    this.timeframe = "",
    this.studentsList = const [],
  });

  final bool loader;
  final bool isScheduleScreen;
  final String timeframe;
  final List<Students> studentsList;

  TripDetailState copyWith({
    bool? loader,
    bool? isScheduleScreen,
    String? timeframe,
    List<Students>? studentsList,
  }) {
    return TripDetailState(
      loader: loader ?? this.loader,
      isScheduleScreen: isScheduleScreen ?? this.isScheduleScreen,
      studentsList: studentsList ?? this.studentsList,
      timeframe: timeframe ?? this.timeframe,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    isScheduleScreen,
    studentsList,
    timeframe,
  ];
}
