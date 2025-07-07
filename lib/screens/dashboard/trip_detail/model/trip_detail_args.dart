import 'package:lpr_driver/apis/models/my_trips_model.dart';

class TripDetailArgs{
  final Routes routeData;
  final bool isScheduleScreen;

  TripDetailArgs({
    required this.routeData,
    required this.isScheduleScreen,
  });
}