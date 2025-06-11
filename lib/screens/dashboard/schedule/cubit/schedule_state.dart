part of 'schedule_cubit.dart';

class ScheduleState extends Equatable {
  final bool loader;
  final bool isAmSelected;
  final bool isPmSelected;
  final DateTime? rangeStart;
  final DateTime? rangeEnd;


  const ScheduleState({
    this.loader = false,
    this.isAmSelected = false,
    this.isPmSelected = false,
    this.rangeStart,
    this.rangeEnd,
  });

  ScheduleState copyWith({
    bool? loader,
    bool? isAmSelected,
    bool? isPmSelected,
    DateTime? rangeStart,
    DateTime? rangeEnd,
    bool clearDateTimeRange = false,
  }) {
    return ScheduleState(
      loader: loader ?? this.loader,
      isAmSelected: isAmSelected ?? this.isAmSelected,
      isPmSelected: isPmSelected ?? this.isPmSelected,
      rangeStart: clearDateTimeRange ? null : rangeStart ?? this.rangeStart,
      rangeEnd: clearDateTimeRange ? null : rangeEnd ?? this.rangeEnd,
    );
  }

  @override
  List<Object?> get props => [loader, isAmSelected, isPmSelected, rangeStart,
    rangeEnd,];
}
