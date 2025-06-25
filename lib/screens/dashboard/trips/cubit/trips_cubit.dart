import 'package:lpr_driver/lpr_driver.dart';

part 'trips_state.dart';

class TripsCubit extends Cubit<TripsState> {
  TripsCubit() : super(TripsState(selectedIndex: 0, previousIndex: 0)) {
    init();
  }

  void refresh(TripsState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void init() {
    setTimeFrame("all");
    setLoadType("today");
    callApi();
  }

  Future<void> callApi({bool showLoader = true}) async {
    await getMyTripsAPI(showLoader: showLoader);
  }

  setTimeFrame(String timeframe) async {
    refresh(state.copyWith(timeframe: timeframe));
    await getMyTripsAPI(showLoader: true);
  }

  setLoadType(String loadType) async {
    refresh(state.copyWith(loadType: loadType));
    await getMyTripsAPI(showLoader: true);
  }

  setSelectedTripIndex(int tripIndex) async {
    refresh(state.copyWith(tripIndex: tripIndex));
  }

  Future<void> refreshMyTripsApi(BuildContext context) async {
    refresh(state.copyWith(routesList: state.routesList));
  }

  Future<void> getMyTripsAPI({bool showLoader = true}) async {
    try {
      if (showLoader) {
        refresh(state.copyWith(loader: true));
      }

      final model = await MyTripsApi.getMyTripsAPI(
        loadType: state.loadType,
        timeFrame: state.timeframe,
        startDate: '',
        endDate: '',
      );
      if (model != null) {
        refresh(state.copyWith(routesList: model.data?.routes));
        refresh(state.copyWith(routesRecordsIds: model.data?.routeRecordIds));
        refresh(state.copyWith(routesCount: model.data?.routesCount));
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    refresh(state.copyWith(loader: false));
  }

  void changeTab(int index) {
    refresh(
      state.copyWith(previousIndex: state.selectedIndex, selectedIndex: index),
    );
  }
}
