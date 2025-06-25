part of 'trips_cubit.dart';

class TripsState extends Equatable {
  const TripsState({
    this.loader = false,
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
      routesList: routesList ?? this.routesList,
      routesRecordsIds: routesRecordsIds ?? this.routesRecordsIds,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      loadType: loadType ?? this.loadType,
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
