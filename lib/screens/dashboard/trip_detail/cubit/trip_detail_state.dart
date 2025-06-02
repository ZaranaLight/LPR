part of 'trip_detail_cubit.dart';

class TripDetailState extends Equatable {
  const TripDetailState({this.loader = false, this.selectedIndex = 0});

  final bool loader;
  final int selectedIndex;

  TripDetailState copyWith({bool? loader, int? selectedIndex}) {
    return TripDetailState(
      loader: loader ?? this.loader,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }

  @override
  List<Object?> get props => [loader, selectedIndex];
}
