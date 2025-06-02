import 'package:lpr_driver/lpr_driver.dart';

class HistoryState extends Equatable {
  final bool isTimeStart;

  const HistoryState({this.isTimeStart = false});

  HistoryState copyWith({bool? isTimeStart}) {
    return HistoryState(isTimeStart: isTimeStart ?? this.isTimeStart);
  }

  @override
  List<Object?> get props => [isTimeStart];
}
