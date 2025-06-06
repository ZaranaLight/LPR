import 'package:lpr_driver/lpr_driver.dart';

part 'schedule_state.dart';

class ScheduleCubit extends Cubit<ScheduleState> {
  ScheduleCubit() : super(ScheduleState());

  void toggleAmTrip() {
    refresh(state.copyWith(isAmSelected: !state.isAmSelected));
  }

  void togglePmTrip() {
    refresh(state.copyWith(isPmSelected: !state.isPmSelected));
  }

  void refresh(ScheduleState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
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
              Navigator.of(context).pop(); // close popup after selection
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
