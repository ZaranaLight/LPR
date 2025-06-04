import 'package:lpr_driver/lpr_driver.dart';

part 'trip_tracking_state.dart';

class TripTrackingCubit extends Cubit<TripTrackingState> {
  TripTrackingCubit() : super(TripTrackingState());

  void refresh(TripTrackingState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void toggleTimeStart() {
    refresh(state.copyWith(isTimeStart: !state.isTimeStart));
  }

  void updateStatusToPickUp(int index, int newStatus) {
    final updatedList = List<Map<String, dynamic>>.from(state.statusList);
    updatedList[index] = {...updatedList[index], 'status': newStatus};
    refresh(state.copyWith(statusList: updatedList));
  }

  void updateStatusToNoShow(int index, int newStatus) {
    final updatedList = List<Map<String, dynamic>>.from(state.statusList);
    updatedList[index] = {...updatedList[index], 'status': newStatus};
    refresh(state.copyWith(statusList: updatedList));
  }
}
