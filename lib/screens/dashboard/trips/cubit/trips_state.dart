part of 'trips_cubit.dart';

class TripsState extends Equatable {
  const TripsState({
    this.loader = false,
    this.tripIndex = 0,
    this.selectedIndex = 0,
    this.previousIndex = 0,
    this.loadType = "",
    this.timeframe = "",
    this.startDate = "",
    this.endDate = "",
    this.routesCount = 0,
    this.routesRecordsIds = const [],
    this.routesList = const [],
  });

  final bool loader;
  final int tripIndex;
  final int selectedIndex;
  final int previousIndex;
  final String loadType;
  final String timeframe;
  final String startDate;
  final String endDate;
  final int routesCount;
  final List<Routes> routesList;
  final List<int>? routesRecordsIds;

  TripsState copyWith({
    bool? loader,
    int? selectedIndex,
    int? tripIndex,
    int? previousIndex,
    String? loadType,
    String? timeframe,
    String? startDate,
    String? endDate,
    int? routesCount,
    List<Routes>? routesList,
    List<int>? routesRecordsIds,
  }) {
    return TripsState(
      loader: loader ?? this.loader,
      tripIndex: tripIndex ?? this.tripIndex,
      routesRecordsIds: routesRecordsIds ?? this.routesRecordsIds,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      loadType: loadType ?? this.loadType,
      routesList: routesList ?? this.routesList,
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
    routesList,
    routesCount,
    routesRecordsIds,
    loadType,
    timeframe,
    startDate,
    endDate,
  ];
}
