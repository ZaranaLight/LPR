part of 'trips_cubit.dart';

class TripsState extends Equatable {
  const TripsState({this.loader = false});

  final bool loader;

  TripsState copyWith({bool? loader}) {
    return TripsState(loader: loader ?? this.loader);
  }

  @override
  List<Object> get props => [loader];
}
