part of 'trip_tracking_cubit.dart';

class TripTrackingState extends Equatable{
  final bool isTimeStart;

 final List<Map<String, dynamic>> statusList  ;

  TripTrackingState({
    this.isTimeStart = false,
    List<Map<String, dynamic>>? statusList,
  }) : statusList =
           statusList ??
           [
             {
               "name": "Leslie Alexander",
               "add": "2464 Royal Ln. Mesa, New Jersey 45463",
               "pickupTime": "08:00 AM",
               "status": 0,
             },
             {
               "name": "Cameron Williamson",
               "add": "8502 Preston Rd. Inglewood, Maine 98380",
               "pickupTime": "08:05 AM",
               "status": 0,
             },
             {
               "name": "Cody Fisher",
               "add": "2972 Westheimer Rd. Santa Ana, Illinois 85486",
               "pickupTime": "08:15 AM",
               "status": 0,
             },
             {
               "name": "Guy Hawkins",
               "add": "8502 Preston Rd. Inglewood, Maine 98380",
               "pickupTime": "08:25 AM",
               "status": 0,
             },
           ];

  TripTrackingState copyWith({
    bool? isTimeStart,
    List<Map<String, dynamic>>? statusList,
  }) {
    return TripTrackingState(
      isTimeStart: isTimeStart ?? this.isTimeStart,
      statusList: statusList ?? this.statusList,
    );
  }

  @override
  List<Object?> get props => [isTimeStart, statusList];
}
