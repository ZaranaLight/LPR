import 'package:lpr_driver/apis/models/my_trips_model.dart';

class TripDetailArgs{
  final List<Students> studentsList ;
  final bool isScheduleScreen;
  final bool isFinalDestinationSelected;
  final String? timeFrame;

  TripDetailArgs({
    required this.studentsList,
    required this.isScheduleScreen,
    required this.isFinalDestinationSelected,
    required this.timeFrame,
  });
}