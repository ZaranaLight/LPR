part of 'trips_cubit.dart';

class TripsState extends Equatable {
  const TripsState({
    this.loader = false,
    this.selectedIndex = 0,
    this.previousIndex = 0,
    this.timeframe = "",
    this.startDate = "",
    this.endDate = "",
    this.mainRoutesList = const [],
  });

  final bool loader;
  final int selectedIndex;
  final int previousIndex;
  final String timeframe;
  final String startDate;
  final String endDate;
  final List<Routes> mainRoutesList;

  TripsState copyWith({
    bool? loader,
    int? selectedIndex,
    int? previousIndex,
    String? timeframe,
    String? startDate,
    String? endDate,
    List<Routes>? mainRoutesList,
  }) {
    return TripsState(
      loader: loader ?? this.loader,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      mainRoutesList: mainRoutesList ?? this.mainRoutesList,
      timeframe: timeframe ?? this.timeframe,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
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
