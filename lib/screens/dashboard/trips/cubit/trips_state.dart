part of 'trips_cubit.dart';

class TripsState extends Equatable {
  const TripsState({
    this.loader = false,
    this.tripIndex = 0,
    this.selectedIndex = 0,
    this.previousIndex = 0,
    this.timeframe = "",
    this.startDate = "",
    this.endDate = "",
    this.routesCount = 0,
    this.routesRecordsIds = const [],
    this.mainRoutesList = const [],
  });

  final bool loader;
  final int tripIndex;
  final int selectedIndex;
  final int previousIndex;
  final String timeframe;
  final String startDate;
  final String endDate;
  final int routesCount;
  final List<Routes> mainRoutesList;
  final List<int>? routesRecordsIds;

  TripsState copyWith({
    bool? loader,
    int? selectedIndex,
    int? tripIndex,
    int? previousIndex,
    String? timeframe,
    String? startDate,
    String? endDate,
    int? routesCount,
    List<Routes>? mainRoutesList,
    List<int>? routesRecordsIds,
  }) {
    return TripsState(
      loader: loader ?? this.loader,
      tripIndex: tripIndex ?? this.tripIndex,
      routesRecordsIds: routesRecordsIds ?? this.routesRecordsIds,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      mainRoutesList: mainRoutesList ?? this.mainRoutesList,
      timeframe: timeframe ?? this.timeframe,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      previousIndex: previousIndex ?? this.previousIndex,
      routesCount: routesCount ?? this.routesCount,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    tripIndex,
    selectedIndex,
    previousIndex,
    mainRoutesList,
    routesCount,
    routesRecordsIds,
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
