part of 'schedule_cubit.dart';

class ScheduleState extends Equatable {
  final bool loader;
  final bool isAmSelected;
  final bool isPmSelected;

  const ScheduleState({
    this.loader = false,
    this.isAmSelected = false,
    this.isPmSelected = false,
  });

  ScheduleState copyWith({
    bool? loader,
    bool? isAmSelected,
    bool? isPmSelected,
  }) {
    return ScheduleState(
      loader: loader ?? this.loader,
      isAmSelected: isAmSelected ?? this.isAmSelected,
      isPmSelected: isPmSelected ?? this.isPmSelected,
    );
  }

  @override
  List<Object?> get props => [loader, isAmSelected, isPmSelected];
}
