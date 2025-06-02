part of 'trips_cubit.dart';

class TripsState extends Equatable {
  const TripsState({this.loader = false, this.selectedIndex = 0});

  final bool loader;
  final int selectedIndex;

  TripsState copyWith({bool? loader, int? selectedIndex}) {
    return TripsState(
      loader: loader ?? this.loader,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }

  @override
  List<Object?> get props => [loader, selectedIndex];
}
