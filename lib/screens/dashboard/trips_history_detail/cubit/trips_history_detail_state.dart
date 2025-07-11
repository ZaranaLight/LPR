part of 'trips_history_detail_cubit.dart';

class TripsHistoryDetailState extends Equatable {
  const TripsHistoryDetailState({
    this.loader = false,
    this.tripDetails,
  });

  final bool loader;
  final TripDetailArgs? tripDetails;

  TripsHistoryDetailState copyWith({
    bool? loader,
    TripDetailArgs? tripDetails,
  }) {
    return TripsHistoryDetailState(
      loader: loader ?? this.loader,
      tripDetails: tripDetails ?? this.tripDetails,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    tripDetails,
  ];
}
