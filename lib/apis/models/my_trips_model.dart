import 'package:lpr_driver/common/extensions.dart';

class MyTripsModelClass {
  int? routesCount;
  List<int>? routeRecordIds;
  List<Routes>? routes;

  MyTripsModelClass({this.routesCount, this.routeRecordIds, this.routes});

  MyTripsModelClass.fromJson(Map<String, dynamic> json) {
    routesCount = json['routes_count'];
    routeRecordIds = json['route_record_ids'].cast<int>();
    routes = <Routes>[];
    if (json['routes'] != null) {
      json['routes'].forEach((v) {
        routes!.add(Routes.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['routes_count'] = routesCount;
    data['route_record_ids'] = routeRecordIds;
    if (routes != null) {
      data['routes'] = routes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Routes {
  int? routeRecordId;
  String? routeId;
  bool? forAmPeriod;
  String? timeframe;
  DateTime? tripDate;
  int? tripStatusId;
  String? tripStatus;
  double? estimatedDistance;
  int? estimatedDurationMins;
  DriverStartLocation? driverStartLocation;
  String? driverEtaTime;
  String? driverStartTime;
  int? driverId;
  String? driverName;
  String? driverPhone;
  int? vehicleId;
  String? vehicleLicenseNumber;
  String? vehicleType;
  int? vehicleCapacity;
  int? studentsCount;
  List<int>? studentsIds;
  List<Student>? students;
  int? pendingCount;
  int? noShowCount;
  int? successCount;
  List<Stop>? stops;

  Routes({
    this.routeRecordId,
    this.routeId,
    this.forAmPeriod,
    this.timeframe,
    this.tripDate,
    this.tripStatusId,
    this.tripStatus,
    this.estimatedDistance,
    this.estimatedDurationMins,
    this.driverStartLocation,
    this.driverEtaTime,
    this.driverStartTime,
    this.driverId,
    this.driverName,
    this.driverPhone,
    this.vehicleId,
    this.vehicleLicenseNumber,
    this.vehicleType,
    this.vehicleCapacity,
    this.studentsCount,
    this.studentsIds,
    this.students,
    this.pendingCount,
    this.noShowCount,
    this.successCount,
    this.stops,
  });

  Routes.fromJson(Map<String, dynamic> json) {
    routeRecordId = json['route_record_id'];
    routeId = json['route_id'];
    forAmPeriod = json['for_am_period'];
    timeframe = json['timeframe'];
    tripDate = json['trip_date']?.toString().tryDate;
    tripStatusId = json['trip_status_id'];
    tripStatus = json['trip_status'];
    estimatedDistance = json['estimated_distance'];
    estimatedDurationMins = json['estimated_duration_mins'];
    driverStartLocation = json['driver_start_location'] != null ? DriverStartLocation.fromJson(json['driver_start_location']) : null;
    driverEtaTime = json['driver_eta_time'];
    driverStartTime = json['driver_start_time'];
    driverId = json['driver_id'];
    driverName = json['driver_name'];
    driverPhone = json['driver_phone'];
    vehicleId = json['vehicle_id'];
    vehicleLicenseNumber = json['vehicle_license_number'];
    vehicleType = json['vehicle_type'];
    vehicleCapacity = json['vehicle_capacity'];
    studentsCount = json['students_count'];
    studentsIds = json['students_ids'].cast<int>();
    students = <Student>[];
    if (json['students'] != null) {
      json['students'].forEach((v) {
        students!.add(Student.fromJson(v));
      });
    }
    pendingCount = json['pending_count'];
    noShowCount = json['no_show_count'];
    successCount = json['success_count'];
    stops = <Stop>[];
    if (json['stops'] != null) {
      json['stops'].forEach((v) {
        stops!.add(Stop.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['route_record_id'] = routeRecordId;
    data['route_id'] = routeId;
    data['for_am_period'] = forAmPeriod;
    data['timeframe'] = timeframe;
    data['trip_date'] = tripDate?.toYyyyMmDd;
    data['trip_status_id'] = tripStatusId;
    data['trip_status'] = tripStatus;
    data['estimated_distance'] = estimatedDistance;
    data['estimated_duration_mins'] = estimatedDurationMins;
    if (driverStartLocation != null) {
      data['driver_start_location'] = driverStartLocation!.toJson();
    }
    data['driver_eta_time'] = driverEtaTime;
    data['driver_start_time'] = driverStartTime;
    data['driver_id'] = driverId;
    data['driver_name'] = driverName;
    data['driver_phone'] = driverPhone;
    data['vehicle_id'] = vehicleId;
    data['vehicle_license_number'] = vehicleLicenseNumber;
    data['vehicle_type'] = vehicleType;
    data['vehicle_capacity'] = vehicleCapacity;
    data['students_count'] = studentsCount;
    data['students_ids'] = studentsIds;
    if (students != null) {
      data['students'] = students!.map((v) => v.toJson()).toList();
    }
    data['pending_count'] = pendingCount;
    data['no_show_count'] = noShowCount;
    data['success_count'] = successCount;
    if (stops != null) {
      data['stops'] = stops!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DriverStartLocation {
  String? address;
  double? latitude;
  double? longitude;

  DriverStartLocation({this.address, this.latitude, this.longitude});

  DriverStartLocation.fromJson(Map<String, dynamic> json) {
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

class Student {
  int? studentId;
  String? studentName;
  int? genderId;
  String? gender;
  int? gradeId;
  String? grade;
  int? institutionId;
  String? institutionName;
  int? clientOrderId;
  int? clientId;
  bool? forAmPeriod;
  String? timeframe;
  bool? forGroupTrip;
  int? studentTripStatusId;
  String? studentTripStatus;
  int? payableToDriverAmount;
  int? billableToClientAmount;
  int? driverTipAmount;
  int? totalPayableToDriver;
  String? specialInstructions;
  List<AddOnsYesNo>? addOnsYesNo;
  String? pickupTime;
  String? pickupAddress;
  double? pickupLatitude;
  double? pickupLongitude;
  String? dropOffTime;
  String? dropOffAddress;
  double? dropOffLatitude;
  double? dropOffLongitude;
  int? remainingSeconds;
  String? studentStopStatus;

  Student({
    this.studentId,
    this.studentName,
    this.genderId,
    this.gender,
    this.gradeId,
    this.grade,
    this.institutionId,
    this.institutionName,
    this.clientOrderId,
    this.clientId,
    this.forAmPeriod,
    this.timeframe,
    this.forGroupTrip,
    this.studentTripStatusId,
    this.studentTripStatus,
    this.payableToDriverAmount,
    this.billableToClientAmount,
    this.driverTipAmount,
    this.totalPayableToDriver,
    this.specialInstructions,
    this.addOnsYesNo,
    this.pickupTime,
    this.pickupAddress,
    this.pickupLatitude,
    this.pickupLongitude,
    this.dropOffTime,
    this.dropOffAddress,
    this.dropOffLatitude,
    this.dropOffLongitude,
    this.remainingSeconds,
    this.studentStopStatus,
  });

  Student.fromJson(Map<String, dynamic> json) {
    studentId = json['student_id'];
    studentName = json['student_name'];
    genderId = json['gender_id'];
    gender = json['gender'];
    gradeId = json['grade_id'];
    grade = json['grade'];
    institutionId = json['institution_id'];
    institutionName = json['institution_name'];
    clientOrderId = json['client_order_id'];
    clientId = json['client_id'];
    forAmPeriod = json['for_am_period'];
    timeframe = json['timeframe'];
    forGroupTrip = json['for_group_trip'];
    studentTripStatusId = json['student_trip_status_id'];
    studentTripStatus = json['student_trip_status'];
    payableToDriverAmount = json['payable_to_driver_amount'];
    billableToClientAmount = json['billable_to_client_amount'];
    driverTipAmount = json['driver_tip_amount'];
    totalPayableToDriver = json['total_payable_to_driver'];
    specialInstructions = json['special_instructions'];
    addOnsYesNo = <AddOnsYesNo>[];
    if (json['add_ons_yes_no'] != null) {
      json['add_ons_yes_no'].forEach((v) {
        addOnsYesNo!.add(AddOnsYesNo.fromJson(v));
      });
    }
    pickupTime = json['pickup_time'];
    pickupAddress = json['pickup_address'];
    pickupLatitude = json['pickup_latitude'];
    pickupLongitude = json['pickup_longitude'];
    dropOffTime = json['dropoff_time'];
    dropOffAddress = json['dropoff_address'];
    dropOffLatitude = json['dropoff_latitude'];
    dropOffLongitude = json['dropoff_longitude'];
    remainingSeconds = json['remaining_seconds'] ?? 0;
    studentStopStatus = json['student_stop_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['student_id'] = studentId;
    data['student_name'] = studentName;
    data['gender_id'] = genderId;
    data['gender'] = gender;
    data['grade_id'] = gradeId;
    data['grade'] = grade;
    data['institution_id'] = institutionId;
    data['institution_name'] = institutionName;
    data['client_order_id'] = clientOrderId;
    data['client_id'] = clientId;
    data['for_am_period'] = forAmPeriod;
    data['timeframe'] = timeframe;
    data['for_group_trip'] = forGroupTrip;
    data['student_trip_status_id'] = studentTripStatusId;
    data['student_trip_status'] = studentTripStatus;
    data['payable_to_driver_amount'] = payableToDriverAmount;
    data['billable_to_client_amount'] = billableToClientAmount;
    data['driver_tip_amount'] = driverTipAmount;
    data['total_payable_to_driver'] = totalPayableToDriver;
    data['special_instructions'] = specialInstructions;
    if (addOnsYesNo != null) {
      data['add_ons_yes_no'] = addOnsYesNo!.map((v) => v.toJson()).toList();
    }
    data['pickup_time'] = pickupTime;
    data['pickup_address'] = pickupAddress;
    data['pickup_latitude'] = pickupLatitude;
    data['pickup_longitude'] = pickupLongitude;
    data['dropoff_time'] = dropOffTime;
    data['dropoff_address'] = dropOffAddress;
    data['dropoff_latitude'] = dropOffLatitude;
    data['dropoff_longitude'] = dropOffLongitude;
    data['remaining_seconds'] = remainingSeconds;
    data['student_stop_status'] = studentStopStatus;
    return data;
  }
}

class Stop {
  int? routeRecordId;
  int? stopId;
  int? stopTypeId;
  String? stopType;
  int? stopStatusId;
  String? stopStatus;
  String? plannedTa;
  String? etaTime;
  bool? stopInProgress;
  bool? stopCompleted;
  int? studentsCount;
  List<StudentsList>? studentsList;

  Stop({
    this.routeRecordId,
    this.stopId,
    this.stopTypeId,
    this.stopType,
    this.stopStatusId,
    this.stopStatus,
    this.plannedTa,
    this.etaTime,
    this.stopInProgress,
    this.stopCompleted,
    this.studentsCount,
    this.studentsList,
  });

  Stop.fromJson(Map<String, dynamic> json) {
    routeRecordId = json['route_record_id'];
    stopId = json['stop_id'];
    stopTypeId = json['stop_type_id'];
    stopType = json['stop_type'];
    stopStatusId = json['stop_status_id'];
    stopStatus = json['stop_status'];
    plannedTa = json['planned_ta'];
    etaTime = json['eta_time'] ?? json['actual_ta'];
    stopInProgress = json['stop_in_progress'];
    stopCompleted = json['stop_completed'];
    studentsCount = json['students_count'];
    studentsList = json['student_list'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['route_record_id'] = routeRecordId;
    data['stop_id'] = stopId;
    data['stop_type_id'] = stopTypeId;
    data['stop_type'] = stopType;
    data['stop_status_id'] = stopStatusId;
    data['stop_status'] = stopStatus;
    data['planned_ta'] = plannedTa;
    data['eta_time'] = etaTime;
    data['stop_in_progress'] = stopInProgress;
    data['stop_completed'] = stopCompleted;
    data['students_count'] = studentsCount;
    data['student_list'] = studentsList;
    return data;
  }
}

class StudentsList {
  int? studentId;
  bool? noShow;
  bool? stopSkipped;
  int? clientOrderId;
  String? studentName;
  int? genderId;
  String? gender;
  int? gradeId;
  String? grade;

  StudentsList({
    this.studentId,
    this.noShow,
    this.stopSkipped,
    this.clientOrderId,
    this.studentName,
    this.genderId,
    this.gender,
    this.gradeId,
    this.grade,
  });

  StudentsList.fromJson(Map<String, dynamic> json) {
    studentId = json['student_id'];
    noShow = json['no_show'];
    stopSkipped = json['stop_skipped'];
    clientOrderId = json['client_order_id'];
    studentName = json['student_name'];
    genderId = json['gender_id'];
    gender = json['gender'];
    gradeId = json['grade_id'];
    grade = json['grade'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['student_id'] = studentId;
    data['no_show'] = noShow;
    data['stop_skipped'] = stopSkipped;
    data['client_order_id'] = clientOrderId;
    data['student_name'] = studentName;
    data['gender_id'] = genderId;
    data['gender'] = gender;
    data['grade_id'] = gradeId;
    return data;
  }
}

class AddOnsYesNo {
  int? rideAddOnId;
  String? rideAddOnName;
  bool? addOnChecked;

  AddOnsYesNo({this.rideAddOnId, this.rideAddOnName, this.addOnChecked});

  AddOnsYesNo.fromJson(Map<String, dynamic> json) {
    rideAddOnId = json['ride_add_on_id'];
    rideAddOnName = json['ride_add_on_name'];
    addOnChecked = json['add_on_checked'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ride_add_on_id'] = rideAddOnId;
    data['ride_add_on_name'] = rideAddOnName;
    data['add_on_checked'] = addOnChecked;
    return data;
  }
}