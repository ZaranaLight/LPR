class MyTripsModelClass {
  int? routesCount;
  List<int>? routeRecordIds;
  List<Routes>? routes;

  MyTripsModelClass({this.routesCount, this.routeRecordIds, this.routes});

  MyTripsModelClass.fromJson(Map<String, dynamic> json) {
    routesCount = json['routes_count'];
    routeRecordIds = json['route_record_ids'].cast<int>();
    if (json['routes'] != null) {
      routes = <Routes>[];
      json['routes'].forEach((v) {
        routes!.add(new Routes.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['routes_count'] = this.routesCount;
    data['route_record_ids'] = this.routeRecordIds;
    if (this.routes != null) {
      data['routes'] = this.routes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Routes {
  int? routeRecordId;
  bool? forAmPeriod;
  String? timeframe;
  String? tripDate;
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
  List<Students>? students;
  int? pendingCount;
  int? noShowCount;
  int? successCount;

  Routes({
    this.routeRecordId,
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
  });

  Routes.fromJson(Map<String, dynamic> json) {
    routeRecordId = json['route_record_id'];
    forAmPeriod = json['for_am_period'];
    timeframe = json['timeframe'];
    tripDate = json['trip_date'];
    tripStatusId = json['trip_status_id'];
    tripStatus = json['trip_status'];
    estimatedDistance = json['estimated_distance'];
    estimatedDurationMins = json['estimated_duration_mins'];
    driverStartLocation = json['driver_start_location'] != null
        ? new DriverStartLocation.fromJson(json['driver_start_location'])
        : null;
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
    if (json['students'] != null) {
      students = <Students>[];
      json['students'].forEach((v) {
        students!.add(new Students.fromJson(v));
      });
    }
    pendingCount = json['pending_count'];
    noShowCount = json['no_show_count'];
    successCount = json['success_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['route_record_id'] = this.routeRecordId;
    data['for_am_period'] = this.forAmPeriod;
    data['timeframe'] = this.timeframe;
    data['trip_date'] = this.tripDate;
    data['trip_status_id'] = this.tripStatusId;
    data['trip_status'] = this.tripStatus;
    data['estimated_distance'] = this.estimatedDistance;
    data['estimated_duration_mins'] = this.estimatedDurationMins;
    if (this.driverStartLocation != null) {
      data['driver_start_location'] = this.driverStartLocation!.toJson();
    }
    data['driver_eta_time'] = this.driverEtaTime;
    data['driver_start_time'] = this.driverStartTime;
    data['driver_id'] = this.driverId;
    data['driver_name'] = this.driverName;
    data['driver_phone'] = this.driverPhone;
    data['vehicle_id'] = this.vehicleId;
    data['vehicle_license_number'] = this.vehicleLicenseNumber;
    data['vehicle_type'] = this.vehicleType;
    data['vehicle_capacity'] = this.vehicleCapacity;
    data['students_count'] = this.studentsCount;
    data['students_ids'] = this.studentsIds;
    if (this.students != null) {
      data['students'] = this.students!.map((v) => v.toJson()).toList();
    }
    data['pending_count'] = this.pendingCount;
    data['no_show_count'] = this.noShowCount;
    data['success_count'] = this.successCount;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['address'] = this.address;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    return data;
  }
}

class Students {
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
  String? dropoffTime;
  String? dropoffAddress;
  double? dropoffLatitude;
  double? dropoffLongitude;

  Students({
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
    this.dropoffTime,
    this.dropoffAddress,
    this.dropoffLatitude,
    this.dropoffLongitude,
  });

  Students.fromJson(Map<String, dynamic> json) {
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
    if (json['add_ons_yes_no'] != null) {
      addOnsYesNo = <AddOnsYesNo>[];
      json['add_ons_yes_no'].forEach((v) {
        addOnsYesNo!.add(new AddOnsYesNo.fromJson(v));
      });
    }
    pickupTime = json['pickup_time'];
    pickupAddress = json['pickup_address'];
    pickupLatitude = json['pickup_latitude'];
    pickupLongitude = json['pickup_longitude'];
    dropoffTime = json['dropoff_time'];
    dropoffAddress = json['dropoff_address'];
    dropoffLatitude = json['dropoff_latitude'];
    dropoffLongitude = json['dropoff_longitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['student_id'] = this.studentId;
    data['student_name'] = this.studentName;
    data['gender_id'] = this.genderId;
    data['gender'] = this.gender;
    data['grade_id'] = this.gradeId;
    data['grade'] = this.grade;
    data['institution_id'] = this.institutionId;
    data['institution_name'] = this.institutionName;
    data['client_order_id'] = this.clientOrderId;
    data['client_id'] = this.clientId;
    data['for_am_period'] = this.forAmPeriod;
    data['timeframe'] = this.timeframe;
    data['for_group_trip'] = this.forGroupTrip;
    data['student_trip_status_id'] = this.studentTripStatusId;
    data['student_trip_status'] = this.studentTripStatus;
    data['payable_to_driver_amount'] = this.payableToDriverAmount;
    data['billable_to_client_amount'] = this.billableToClientAmount;
    data['driver_tip_amount'] = this.driverTipAmount;
    data['total_payable_to_driver'] = this.totalPayableToDriver;
    data['special_instructions'] = this.specialInstructions;
    if (this.addOnsYesNo != null) {
      data['add_ons_yes_no'] = this.addOnsYesNo!
          .map((v) => v.toJson())
          .toList();
    }
    data['pickup_time'] = this.pickupTime;
    data['pickup_address'] = this.pickupAddress;
    data['pickup_latitude'] = this.pickupLatitude;
    data['pickup_longitude'] = this.pickupLongitude;
    data['dropoff_time'] = this.dropoffTime;
    data['dropoff_address'] = this.dropoffAddress;
    data['dropoff_latitude'] = this.dropoffLatitude;
    data['dropoff_longitude'] = this.dropoffLongitude;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ride_add_on_id'] = this.rideAddOnId;
    data['ride_add_on_name'] = this.rideAddOnName;
    data['add_on_checked'] = this.addOnChecked;
    return data;
  }
}
