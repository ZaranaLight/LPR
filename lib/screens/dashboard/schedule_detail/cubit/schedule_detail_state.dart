part of 'schedule_detail_cubit.dart';

class ScheduleDetailState extends Equatable {
  const ScheduleDetailState({this.loader = false, this.selectedIndex = 0});

  final bool loader;
  final int selectedIndex;

  ScheduleDetailState copyWith({bool? loader, int? selectedIndex}) {
    return ScheduleDetailState(
      loader: loader ?? this.loader,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }

  @override
  List<Object?> get props => [loader, selectedIndex];
}
