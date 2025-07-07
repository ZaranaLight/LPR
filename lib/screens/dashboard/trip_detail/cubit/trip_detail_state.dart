part of 'trip_detail_cubit.dart';

class TripDetailState extends Equatable {
  const TripDetailState({
    this.loader = false,
    this.tripDetails,
    this.markerDataList = const [],
  });

  final bool loader;
  final TripDetailArgs? tripDetails;
  final List<MarkerData> markerDataList;

  TripDetailState copyWith({
    bool? loader,
    TripDetailArgs? tripDetails,
    List<MarkerData>? markerDataList,
  }) {
    return TripDetailState(
      loader: loader ?? this.loader,
      tripDetails: tripDetails ?? this.tripDetails,
      markerDataList: markerDataList ?? this.markerDataList,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    tripDetails,
    markerDataList,
  ];
}
