import 'package:lpr_driver/lpr_driver.dart';

part 'trip_detail_state.dart';

class TripDetailCubit extends Cubit<TripDetailState> {
  TripDetailCubit(bool isScheduleScreen)
      : super(TripDetailState()) {
    refresh(state.copyWith(isScheduleScreen: isScheduleScreen));
  }

  final ScrollController scrollController = ScrollController();
  void refresh(TripDetailState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void changeTab(int index) {
    refresh(state.copyWith(selectedIndex: index));
  }
}
