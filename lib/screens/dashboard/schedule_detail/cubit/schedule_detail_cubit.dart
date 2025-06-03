import 'package:lpr_driver/lpr_driver.dart';

part 'schedule_detail_state.dart';

class ScheduleDetailCubit extends Cubit<ScheduleDetailState> {
  ScheduleDetailCubit() : super(ScheduleDetailState());

  void refresh(ScheduleDetailState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void changeTab(int index) {
    refresh(state.copyWith(selectedIndex: index));
  }
}
