import 'package:lpr_driver/lpr_driver.dart';

class TripHistoryState extends Equatable {
  final bool loader;
  final bool isAmSelected;
  final bool isPmSelected;

  const TripHistoryState({
    this.loader = false,
    this.isAmSelected = false,
    this.isPmSelected = false,
  });

  TripHistoryState copyWith({
    bool? loader,
    bool? isAmSelected,
    bool? isPmSelected,
  }) {
    return TripHistoryState(
      loader: loader ?? this.loader,
      isAmSelected: isAmSelected ?? this.isAmSelected,
      isPmSelected: isPmSelected ?? this.isPmSelected,
    );
  }

  @override
  List<Object?> get props => [loader, isAmSelected, isPmSelected];
}
