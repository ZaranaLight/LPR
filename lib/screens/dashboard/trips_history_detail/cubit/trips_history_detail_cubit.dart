import 'package:lpr_driver/lpr_driver.dart';

part 'trips_history_detail_state.dart';

class TripsHistoryDetailCubit extends Cubit<TripsHistoryDetailState> {
  TripsHistoryDetailCubit() : super(TripsHistoryDetailState());

  void refresh(TripsHistoryDetailState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }
}
