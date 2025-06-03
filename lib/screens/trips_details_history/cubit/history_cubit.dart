import 'package:lpr_driver/lpr_driver.dart';

part 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit() : super(HistoryState());

  void toggleTimeStart() {
    emit(state.copyWith(isTimeStart: !state.isTimeStart));
  }

  void updateStatusToPickUp(int index, int newStatus) {
    final updatedList = List<Map<String, dynamic>>.from(state.statusList);
    updatedList[index] = {...updatedList[index], 'status': newStatus};
    emit(state.copyWith(statusList: updatedList));
  }

  void updateStatusToNoShow(int index, int newStatus) {
    final updatedList = List<Map<String, dynamic>>.from(state.statusList);
    updatedList[index] = {...updatedList[index], 'status': newStatus};
    emit(state.copyWith(statusList: updatedList));
  }
}
