part of 'schedule_cubit.dart';

class ScheduleState extends Equatable {
  const ScheduleState({
    this.loader = false,
    this.selectedIndex = 0,
    this.previousIndex = 0,
    this.timeframe = "",
    this.startDate,
    this.endDate,
    this.mainRoutesList = const [],
  });

  final bool loader;
  final int selectedIndex;
  final int previousIndex;
  final String timeframe;
  final DateTime? startDate;
  final DateTime? endDate;
  final List<Routes> mainRoutesList;

  ScheduleState copyWith({
    bool? loader,
    int? selectedIndex,
    int? previousIndex,
    String? timeframe,
    DateTime? startDate,
    DateTime? endDate,
    List<Routes>? mainRoutesList,
    bool clearDateTimeRange = false,
  }) {
    return ScheduleState(
      loader: loader ?? this.loader,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      mainRoutesList: mainRoutesList ?? this.mainRoutesList,
      timeframe: timeframe ?? this.timeframe,
      startDate: clearDateTimeRange ? null : startDate ?? this.startDate,
      endDate: clearDateTimeRange ? null : endDate ?? this.endDate,
      previousIndex: previousIndex ?? this.previousIndex,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    selectedIndex,
    previousIndex,
    mainRoutesList,
    timeframe,
    startDate,
    endDate,
  ];

  List<Routes> get routesList {
    if(timeframe == 'all') {
      return mainRoutesList;
    }
    return mainRoutesList.where((element) => element.timeframe == timeframe).toList();
  }
}
