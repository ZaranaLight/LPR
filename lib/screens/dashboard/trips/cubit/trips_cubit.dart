import 'package:lpr_driver/lpr_driver.dart';

part 'trips_state.dart';

class TripsCubit extends Cubit<TripsState> {
  TripsCubit() : super(TripsState());

  void refresh(TripsState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }
}
