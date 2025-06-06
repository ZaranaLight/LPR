part of 'trip_detail_cubit.dart';

class TripDetailState extends Equatable {
  const TripDetailState({this.loader = false, this.selectedIndex = 0,this.isScheduleScreen=false});

  final bool loader;
  final int selectedIndex;
  final bool isScheduleScreen;
  TripDetailState copyWith({bool? loader, int? selectedIndex,bool? isScheduleScreen}) {
    return TripDetailState(
      loader: loader ?? this.loader,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isScheduleScreen: isScheduleScreen ?? this.isScheduleScreen,
    );
  }

  @override
  List<Object?> get props => [loader, selectedIndex,isScheduleScreen];
}
