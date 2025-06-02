import 'package:lpr_driver/common/widget/date_range_picker.dart';
import 'package:lpr_driver/lpr_driver.dart';

class TripHistoryCubit extends Cubit<TripHistoryState> {
  TripHistoryCubit() : super(TripHistoryState());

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
