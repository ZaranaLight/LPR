import 'package:lpr_driver/apis/models/my_trips_model.dart';

class TripStopData {
  int? stopsCount;
  List<int>? stopIds;
  int? studentCount;
  List<int>? studentIds;
  List<Stop>? stops;
  int? forDriverId;

  TripStopData({
    this.stopsCount,
    this.stopIds,
    this.studentCount,
    this.studentIds,
    this.stops,
    this.forDriverId,
  });

  TripStopData.fromJson(Map<String, dynamic> json) {
    stopsCount = json['stops_count'];
    stopIds = json['stop_ids'];
    studentCount = json['student_count'];
    studentIds = json['student_ids'];
    forDriverId = json['for_driver_id'];
    stops = <Stop>[];
    if (json['stops'] != null) {
      json['stops'].forEach((v) {
        stops!.add(Stop.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stops_count'] = stopsCount;
    data['stop_ids'] = stopIds;
    data['student_count'] = studentCount;
    data['student_ids'] = studentIds;
    if (stops != null) {
      data['stops'] = stops!.map((v) => v.toJson()).toList();
    }
    data['for_driver_id'] = forDriverId;
    return data;
  }
}

class Location {
  final String? address;
  final double? latitude;
  final double? longitude;

  Location({
    this.address,
    this.latitude,
    this.longitude,
  });

  Location copyWith({
    String? address,
    double? latitude,
    double? longitude,
  }) =>
      Location(
        address: address ?? this.address,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
      );
}