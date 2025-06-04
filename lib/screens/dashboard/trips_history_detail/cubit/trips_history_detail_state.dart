part of 'trips_history_detail_cubit.dart';

class TripsHistoryDetailState extends Equatable {
  const TripsHistoryDetailState({this.loader = false});

  final bool loader;

  TripsHistoryDetailState copyWith({bool? loader, int? selectedIndex}) {
    return TripsHistoryDetailState(loader: loader ?? this.loader);
  }

  @override
  List<Object?> get props => [loader];
}
