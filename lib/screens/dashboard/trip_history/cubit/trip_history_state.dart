import 'package:lpr_driver/lpr_driver.dart';

class TripHistoryState extends Equatable {
  final bool loader;
  final bool isAmSelected;
  final bool isPmSelected;
  final DateTime? rangeStart;
  final DateTime? rangeEnd;

  const TripHistoryState({
    this.loader = false,
    this.isAmSelected = false,
    this.isPmSelected = false,
    this.rangeStart,
    this.rangeEnd,
  });

  TripHistoryState copyWith({
    bool? loader,
    bool? isAmSelected,
    bool? isPmSelected,
    DateTime? rangeStart,
    DateTime? rangeEnd,
    bool clearDateTimeRange = false,
  }) {
    return TripHistoryState(
      loader: loader ?? this.loader,
      isAmSelected: isAmSelected ?? this.isAmSelected,
      isPmSelected: isPmSelected ?? this.isPmSelected,
      rangeStart: clearDateTimeRange ? null : rangeStart ?? this.rangeStart,
      rangeEnd: clearDateTimeRange ? null : rangeEnd ?? this.rangeEnd,
    );
  }

  @override
  List<Object?> get props => [loader, isAmSelected, isPmSelected,rangeStart, rangeEnd];
}
