import 'package:lpr_driver/apis/models/trip_stops_list_model.dart';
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
    latitude = double.tryParse('${json['latitude'] ?? 0}');
    longitude = double.tryParse('${json['longitude'] ?? 0}');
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
  final int? studentId;
  final String? studentName;
  final int? genderId;
  final String? gender;
  final int? gradeId;
  final String? grade;
  final int? institutionId;
  final String? institutionName;
  final int? clientOrderId;
  final int? clientId;
  final bool? forAmPeriod;
  final String? timeframe;
  final bool? forGroupTrip;
  final int? studentTripStatusId;
  final String? studentTripStatus;
  final double? payableToDriverAmount;
  final double? billableToClientAmount;
  final double? driverTipAmount;
  final double? totalPayableToDriver;
  final String? specialInstructions;
  final List<AddOnsYesNo>? addOnsYesNo;
  final String? pickupTime;
  final String? pickupAddress;
  final double? pickupLatitude;
  final double? pickupLongitude;
  final String? dropOffTime;
  final String? dropOffAddress;
  final double? dropOffLatitude;
  final double? dropOffLongitude;
  final String? studentStopStatus;

  /// Extra Parameter
  final int? remainingSeconds;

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

  Student copyWith({
    int? studentId,
    String? studentName,
    int? genderId,
    String? gender,
    int? gradeId,
    String? grade,
    int? institutionId,
    String? institutionName,
    int? clientOrderId,
    int? clientId,
    bool? forAmPeriod,
    String? timeframe,
    bool? forGroupTrip,
    int? studentTripStatusId,
    String? studentTripStatus,
    double? payableToDriverAmount,
    double? billableToClientAmount,
    double? driverTipAmount,
    double? totalPayableToDriver,
    String? specialInstructions,
    List<AddOnsYesNo>? addOnsYesNo,
    String? pickupTime,
    String? pickupAddress,
    double? pickupLatitude,
    double? pickupLongitude,
    String? dropOffTime,
    String? dropOffAddress,
    double? dropOffLatitude,
    double? dropOffLongitude,
    int? remainingSeconds,
    String? studentStopStatus,
  }) =>
      Student(
        studentId: studentId ?? this.studentId,
        studentName: studentName ?? this.studentName,
        genderId: genderId ?? this.genderId,
        gender: gender ?? this.gender,
        gradeId: gradeId ?? this.gradeId,
        grade: grade ?? this.grade,
        institutionId: institutionId ?? this.institutionId,
        institutionName: institutionName ?? this.institutionName,
        clientOrderId: clientOrderId ?? this.clientOrderId,
        clientId: clientId ?? this.clientId,
        forAmPeriod: forAmPeriod ?? this.forAmPeriod,
        timeframe: timeframe ?? this.timeframe,
        forGroupTrip: forGroupTrip ?? this.forGroupTrip,
        studentTripStatusId: studentTripStatusId ?? this.studentTripStatusId,
        studentTripStatus: studentTripStatus ?? this.studentTripStatus,
        payableToDriverAmount: double.tryParse('${payableToDriverAmount ?? this.payableToDriverAmount ?? 0}'),
        billableToClientAmount: double.tryParse('${billableToClientAmount ?? this.billableToClientAmount ?? 0}'),
        driverTipAmount: double.tryParse('${driverTipAmount ?? this.driverTipAmount ?? 0}'),
        totalPayableToDriver: double.tryParse('${totalPayableToDriver ?? this.totalPayableToDriver ?? 0}'),
        specialInstructions: specialInstructions ?? this.specialInstructions,
        addOnsYesNo: addOnsYesNo ?? this.addOnsYesNo,
        pickupTime: pickupTime ?? this.pickupTime,
        pickupAddress: pickupAddress ?? this.pickupAddress,
        pickupLatitude: pickupLatitude ?? this.pickupLatitude,
        pickupLongitude: pickupLongitude ?? this.pickupLongitude,
        dropOffTime: dropOffTime ?? this.dropOffTime,
        dropOffAddress: dropOffAddress ?? this.dropOffAddress,
        dropOffLatitude: dropOffLatitude ?? this.dropOffLatitude,
        dropOffLongitude: dropOffLongitude ?? this.dropOffLongitude,
        remainingSeconds: remainingSeconds ?? this.remainingSeconds,
        studentStopStatus: studentStopStatus ?? this.studentStopStatus,
      );

  factory Student.fromJson(Map<String, dynamic> json) => Student(
    studentId: json['student_id'],
    studentName: json['student_name'],
    genderId: json['gender_id'],
    gender: json['gender'],
    gradeId: json['grade_id'],
    grade: json['grade'],
    institutionId: json['institution_id'],
    institutionName: json['institution_name'],
    clientOrderId: json['client_order_id'],
    clientId: json['client_id'],
    forAmPeriod: json['for_am_period'],
    timeframe: json['timeframe'],
    forGroupTrip: json['for_group_trip'],
    studentTripStatusId: json['student_trip_status_id'],
    studentTripStatus: json['student_trip_status'],
    payableToDriverAmount: double.tryParse('${json['payable_to_driver_amount'] ?? 0}'),
    billableToClientAmount: double.tryParse('${json['billable_to_client_amount'] ?? 0}'),
    driverTipAmount: double.tryParse('${json['driver_tip_amount'] ?? 0}'),
    totalPayableToDriver: double.tryParse('${json['total_payable_to_driver'] ?? 0}'),
    specialInstructions: json['special_instructions'],
    addOnsYesNo: json['add_ons_yes_no'] == null ? [] : List<AddOnsYesNo>.from(json['add_ons_yes_no'].map((x) => AddOnsYesNo.fromJson(x))),
    pickupTime: json['pickup_time'],
    pickupAddress: json['pickup_address'],
    pickupLatitude: (json['pickup_latitude'] as num?)?.toDouble(),
    pickupLongitude: (json['pickup_longitude'] as num?)?.toDouble(),
    dropOffTime: json['dropoff_time'],
    dropOffAddress: json['dropoff_address'],
    dropOffLatitude: (json['dropoff_latitude'] as num?)?.toDouble(),
    dropOffLongitude: (json['dropoff_longitude'] as num?)?.toDouble(),
    remainingSeconds: json['remaining_seconds'] ?? 0,
    studentStopStatus: json['student_stop_status'],
  );

  Map<String, dynamic> toJson() => {
    'student_id': studentId,
    'student_name': studentName,
    'gender_id': genderId,
    'gender': gender,
    'grade_id': gradeId,
    'grade': grade,
    'institution_id': institutionId,
    'institution_name': institutionName,
    'client_order_id': clientOrderId,
    'client_id': clientId,
    'for_am_period': forAmPeriod,
    'timeframe': timeframe,
    'for_group_trip': forGroupTrip,
    'student_trip_status_id': studentTripStatusId,
    'student_trip_status': studentTripStatus,
    'payable_to_driver_amount': payableToDriverAmount,
    'billable_to_client_amount': billableToClientAmount,
    'driver_tip_amount': driverTipAmount,
    'total_payable_to_driver': totalPayableToDriver,
    'special_instructions': specialInstructions,
    'add_ons_yes_no': addOnsYesNo == null
        ? []
        : List<dynamic>.from(addOnsYesNo!.map((x) => x.toJson())),
    'pickup_time': pickupTime,
    'pickup_address': pickupAddress,
    'pickup_latitude': pickupLatitude,
    'pickup_longitude': pickupLongitude,
    'dropoff_time': dropOffTime,
    'dropoff_address': dropOffAddress,
    'dropoff_latitude': dropOffLatitude,
    'dropoff_longitude': dropOffLongitude,
    'remaining_seconds': remainingSeconds,
    'student_stop_status': studentStopStatus,
  };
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
  Location? location;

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
    this.location,
  });

  Stop.fromJson(Map<String, dynamic> json) {
    routeRecordId = json['route_record_id'];
    stopId = json['stop_id'];
    stopTypeId = json['stop_type_id'];
    stopType = json['stop_type'];
    stopStatusId = json['stop_status_id'];
    stopStatus = json['stop_status'];
    plannedTa = json['planned_ta'];
    etaTime = json['eta_time'] ?? json['actual_ta'] ?? '--';
    stopInProgress = json['stop_in_progress'];
    stopCompleted = json['stop_completed'];
    studentsCount = json['students_count'];
    studentsList = <StudentsList>[];
    if (json['students'] != null) {
      json['students'].forEach((v) {
        studentsList!.add(StudentsList.fromJson(v));
      });
    }
    location = json['location'] != null ? Location.fromJson(json['location']) : null;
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
    if (studentsList != null) {
      data['students'] = studentsList!.map((v) => v.toJson()).toList();
    }
    data['location'] = location?.toJson();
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
  int? studentTripStatusId;
  String? studentTripStatus;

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
    this.studentTripStatusId,
    this.studentTripStatus,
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
    studentTripStatusId = json['student_trip_status_id'];
    studentTripStatus = json['student_trip_status'];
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
    data['student_trip_status_id'] = studentTripStatusId;
    data['student_trip_status'] = studentTripStatus;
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