import 'package:lpr_driver/apis/models/my_trips_model.dart';

class TripStopData {
  int? stopsCount;
  int? studentCount;
  List<Stop>? stops;
  int? forDriverId;

  TripStopData({
    this.stopsCount,
    this.studentCount,
    this.stops,
    this.forDriverId,
  });

  TripStopData.fromJson(Map<String, dynamic> json) {
    stopsCount = json['stops_count'];
    studentCount = json['student_count'];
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
    data['student_count'] = studentCount;
    if (stops != null) {
      data['stops'] = stops!.map((v) => v.toJson()).toList();
    }
    data['for_driver_id'] = forDriverId;
    return data;
  }
}

class Location {
  String? address;
  double? latitude;
  double? longitude;

  Location({
    this.address,
    this.latitude,
    this.longitude,
  });

  Location.fromJson(Map<String, dynamic> json) {
    address = json['address'];
    latitude = json['latitude'];
    longitude = json['longitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['address'] = address;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    return data;
  }
}