import 'package:lpr_driver/lpr_driver.dart';

part 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit() : super(HistoryState());

  void toggleTimeStart() {
    emit(state.copyWith(isTimeStart: !state.isTimeStart));
  }
}
