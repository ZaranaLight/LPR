import 'package:lpr_driver/lpr_driver.dart';

final GlobalKey calendarKey = GlobalKey();

class CustomDateRangeCalendar extends StatefulWidget {
  final void Function(DateTime start, DateTime end) onRangeSelected;

  const CustomDateRangeCalendar({super.key, required this.onRangeSelected});

  @override
  State<CustomDateRangeCalendar> createState() =>
      CustomDateRangeCalendarState();
}

class CustomDateRangeCalendarState extends State<CustomDateRangeCalendar> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _rangeStart;
  DateTime? _rangeEnd;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 50.h,
          child: TableCalendar(
            key: calendarKey,
            firstDay: DateTime(2020),
            lastDay: DateTime(2030),
            focusedDay: _focusedDay,
            rangeStartDay: _rangeStart,
            rangeEndDay: _rangeEnd,
            currentDay: null,
            calendarFormat: CalendarFormat.month,
            rangeSelectionMode: RangeSelectionMode.toggledOn,
            startingDayOfWeek: StartingDayOfWeek.monday,
            onRangeSelected: (start, end, focusedDay) {
              setState(() {
                _rangeStart = start;
                _rangeEnd = end;
                // _focusedDay = focusedDay;
              });
              // if (start != null && end != null) {
              //   Future.delayed(Duration(milliseconds: 300), () {
              //     widget.onRangeSelected(start, end);
              //   });
              // }
            },
            onPageChanged: (focusedDay) => _focusedDay = focusedDay,
            calendarStyle: CalendarStyle(
              selectedDecoration: BoxDecoration(
                color: ColorRes.creamyBeige,
                shape: BoxShape.circle, // circle with no borderRadius
              ),
              todayDecoration: BoxDecoration(
                color: ColorRes.creamyBeige,
                shape: BoxShape.circle, // circle with no borderRadius
              ),
              selectedTextStyle: styleW600S20.copyWith(color: ColorRes.beige),
              outsideDaysVisible: false,
              rangeHighlightColor: Colors.brown.shade100,
              rangeStartDecoration: BoxDecoration(
                color: ColorRes.creamyBeige,
                shape: BoxShape.circle, // add this line
                // borderRadius: BorderRadius.horizontal(left: Radius.circular(10)),
              ),
              rangeEndDecoration: BoxDecoration(
                color: ColorRes.creamyBeige,
                shape: BoxShape.circle, // add this line
                // borderRadius: BorderRadius.horizontal(right: Radius.circular(10)),
              ),
              withinRangeDecoration: BoxDecoration(
                color: Colors.brown.shade100,
              ),
            ),
            calendarBuilders: CalendarBuilders(
              rangeEndBuilder: (context, day, focusedDay) {
                return GestureDetector(
                  onPanUpdate: (details) {
                    // Calculate which day is currently under the finger
                    DateTime? newEndDate = _getDateFromDragPosition(
                      details.localPosition,
                    );
                    if (newEndDate != null &&
                        newEndDate.isAfter(_rangeStart!)) {
                      setState(() {
                        _rangeEnd = newEndDate;
                        _focusedDay = newEndDate;
                      });
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: ColorRes.creamyBeige,
                      borderRadius: BorderRadius.horizontal(
                        right: Radius.circular(10),
                      ),
                      shape: BoxShape.rectangle,
                    ),
                    child: Center(
                      child: Text(
                        '${day.day}',
                        style: styleW600S20.copyWith(color: ColorRes.beige),
                      ),
                    ),
                  ),
                );
              },
              rangeStartBuilder: (context, day, focusedDay) {
                return Container(
                  decoration: BoxDecoration(
                    color: ColorRes.creamyBeige,
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(10),
                    ),
                    shape: BoxShape.rectangle,
                  ),
                  child: Center(
                    child: Text(
                      '${day.day}',
                      style: styleW600S15.copyWith(color: ColorRes.beige),
                    ),
                  ),
                );
              },
            ),
            headerStyle: HeaderStyle(
              titleCentered: true,
              formatButtonVisible: false,
              leftChevronIcon: Icon(Icons.chevron_left),
              rightChevronIcon: Icon(Icons.chevron_right),
              titleTextStyle: styleW600S16,
            ),
          ),
        ),

        /// Space
        12.pw.spaceVertical,

        /// Submit Button
        SubmitButton(
          title: context.l10n?.ok ?? "",
          onTap: () {
            if (_rangeStart != null && _rangeEnd != null) {
              widget.onRangeSelected(_rangeStart!, _rangeEnd!);
              Navigator.pop(context); // Close the dialog
            }
          },
        ),

        /// Space
        12.pw.spaceVertical,
      ],
    );
  }

  // Add this GlobalKey to your TableCalendar widget
  final GlobalKey calendarKey = GlobalKey();

  DateTime? _getDateFromDragPosition(Offset localPosition) {
    final RenderBox? box =
        calendarKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return null;

    final size = box.size;

    // Number of columns and rows
    const int columns = 7;

    // You need to guess rows - usually 5 or 6 weeks visible in month view
    const int rows = 6;

    // Cell size
    final cellWidth = size.width / columns;
    final cellHeight = size.height / rows;

    // Column and row under the drag pointer
    final col = (localPosition.dx / cellWidth).floor();
    final row = (localPosition.dy / cellHeight).floor();

    if (col < 0 || col >= columns || row < 0 || row >= rows) {
      return null; // outside calendar grid
    }

    // Calculate the first day shown in the calendar grid (including previous month's days)
    final firstDayOfMonth = DateTime(_focusedDay.year, _focusedDay.month, 1);
    final firstDayWeekday = firstDayOfMonth.weekday; // Monday=1...Sunday=7

    // TableCalendar's default firstDayOfWeek is Monday, adjust index accordingly
    int firstVisibleDayOffset = firstDayWeekday - 1; // offset to Monday start

    // Calculate the index of the day in the grid
    int dayIndex = row * columns + col - firstVisibleDayOffset;

    // Get the actual date for this index
    DateTime date = firstDayOfMonth.add(Duration(days: dayIndex));

    return date;
  }
}
