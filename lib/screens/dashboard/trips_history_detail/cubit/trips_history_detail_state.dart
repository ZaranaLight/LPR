part of 'trips_history_detail_cubit.dart';

class TripsHistoryDetailState extends Equatable {
  const TripsHistoryDetailState({
    this.loader = false,
    this.tripDetails,
    this.stopsList = const [],
  });

  final bool loader;
  final List<Stop> stopsList;
  final TripDetailArgs? tripDetails;

  TripsHistoryDetailState copyWith({
    bool? loader,
    List<Stop>? stopsList,
    TripDetailArgs? tripDetails,
  }) {
    return TripsHistoryDetailState(
      loader: loader ?? this.loader,
      stopsList: stopsList ?? this.stopsList,
      tripDetails: tripDetails ?? this.tripDetails,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    stopsList,
    tripDetails,
  ];
}
