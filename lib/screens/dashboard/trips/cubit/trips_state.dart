part of 'trips_cubit.dart';

class TripsState extends Equatable {
  const TripsState({this.loader = false, this.selectedIndex = 0, this.previousIndex = 0});

  final bool loader;
  final int selectedIndex;
  final int previousIndex;

  TripsState copyWith({bool? loader, int? selectedIndex, int? previousIndex}) {
    return TripsState(
      loader: loader ?? this.loader,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      previousIndex: previousIndex ?? this.previousIndex,
    );
  }

  @override
  List<Object?> get props => [loader, selectedIndex,previousIndex];
}
