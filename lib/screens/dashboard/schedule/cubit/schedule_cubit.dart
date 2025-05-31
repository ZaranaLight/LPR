import 'package:lpr_driver/lpr_driver.dart';

part 'schedule_state.dart';

class ScheduleCubit extends Cubit<ScheduleState> {
  ScheduleCubit() : super(ScheduleState());

  void refresh(ScheduleState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }
}
