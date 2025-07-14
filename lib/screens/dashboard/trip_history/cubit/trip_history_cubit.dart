import 'package:lpr_driver/lpr_driver.dart';

part 'trip_history_state.dart';

class TripHistoryCubit extends Cubit<TripHistoryState> {
  TripHistoryCubit() : super(TripHistoryState(selectedIndex: 0, previousIndex: 0)) {
    init();
  }

  void refresh(TripHistoryState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  Future<void> showCustomDateRangePicker(BuildContext context) async {
    DateTime? startDate;
    DateTime? endDate;

    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        insetPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 40),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: CustomDateRangeCalendar(
            onRangeSelected: (start, end) {
              startDate = start;
              endDate = end;
              refresh(state.copyWith(startDate: start, endDate: end));
            },
          ),
        ),
      ),
    );

    // Optional: Use the selected dates
    if (startDate != null && endDate != null) {
      debugPrint('Selected Range: $startDate → $endDate');
      getMyTripsAPI(loadType: 'date-range', startDate: startDate?.toYyyyMmDd ?? '', endDate: endDate?.toYyyyMmDd ?? '');
    }
  }

  void init() {
    setTimeFrame("all");
    callApi();
  }

  Future<void> callApi({bool showLoader = true}) async {
    await getMyTripsAPI(showLoader: showLoader);
  }

  setTimeFrame(String timeframe) async {
    refresh(state.copyWith(timeframe: timeframe));
  }

  Future<void> refreshMyTripsApi(BuildContext context) async {
    await getMyTripsAPI(showLoader: false);
  }

  Future<void> getMyTripsAPI({String loadType = 'history', bool showLoader = true, String startDate = '', String endDate = ''}) async {
    if (!state.loader) {
      try {
        if (showLoader) {
          refresh(state.copyWith(loader: true));
          GlobalData.isLoading = true;
        }

        final model = await MyTripsApi.getMyTripsAPI(
          loadType: loadType,
          timeFrame: 'all',
          startDate: startDate,
          endDate: endDate,
        );

        if (model != null) {
          refresh(
            state.copyWith(
              mainRoutesList: List.from([...(model.data?.routes ?? [])]),
            ),
          );
        }
      } catch (e, stack) {
        showCatchToast(e.toString(), e, stack);
      }
      refresh(state.copyWith(loader: false));
      GlobalData.isLoading = false;
    }
  }

  void changeTab(int index) {
    refresh(
      state.copyWith(previousIndex: state.selectedIndex, selectedIndex: index),
    );
  }
}
