import 'package:lpr_driver/lpr_driver.dart';

part 'trips_history_detail_state.dart';

class TripsHistoryDetailCubit extends Cubit<TripsHistoryDetailState> {
  TripsHistoryDetailCubit(TripDetailArgs? argsModel) : super(TripsHistoryDetailState()) {

    refresh(state.copyWith(
      tripDetails: argsModel,
    ));

    getStudentStops(argsModel?.routeData.routeRecordId);
  }

  void refresh(TripsHistoryDetailState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  Future<void> getStudentStops(routeRecordId, {bool showLoader = true}) async {
    try {
      if (showLoader) {
        refresh(state.copyWith(loader: true));
      }

      final model = await MyTripsApi.getTripStops(routeRecordId: routeRecordId);

      if (model != null) {
        refresh(state.copyWith(stopsList: model.data?.stops));
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    refresh(state.copyWith(loader: false));
  }
}
