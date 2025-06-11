import 'package:lpr_driver/lpr_driver.dart';

class TripHistoryCubit extends Cubit<TripHistoryState> {
  TripHistoryCubit() : super(TripHistoryState());

  void refresh(TripHistoryState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void toggleAmTrip() {
    refresh(state.copyWith(isAmSelected: !state.isAmSelected));
  }

  void togglePmTrip() {
    refresh(state.copyWith(isPmSelected: !state.isPmSelected));
  }

  Future<void> showCustomDateRangePicker(BuildContext context) async {
    DateTime? rangeStart;
    DateTime? rangeEnd;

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
              rangeStart = start;
              rangeEnd = end;
              refresh(state.copyWith(rangeStart: start, rangeEnd: end));
            },
          ),
        ),
      ),
    );
    


    // Optional: Use the selected dates
    if (rangeStart != null && rangeEnd != null) {
      debugPrint('Selected Range: $rangeStart → $rangeEnd');
    }
  }
}
