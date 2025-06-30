import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/trip_detail/model/trip_detail_args.dart';

part 'trip_detail_state.dart';

class TripDetailCubit extends Cubit<TripDetailState> {
  TripDetailCubit(TripDetailArgs? argsModel) : super(TripDetailState()) {
    if (argsModel != null) {
      refresh(
        state.copyWith(
          isScheduleScreen: argsModel.isScheduleScreen,
          studentsList: argsModel.studentsList,
          timeframe: argsModel.timeFrame,
          isFinalDestinationSelected: argsModel.isFinalDestinationSelected,
        ),
      );
    }
  }

  void refresh(TripDetailState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }
}
