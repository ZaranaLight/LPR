import 'package:lpr_driver/lpr_driver.dart';

AppResponse2<T> appResponse2FromJson<T>(
  String str, {
  T Function(Map<String, dynamic>)? converter,
}) => AppResponse2.fromJson(json.decode(str), converter: converter);

String appResponse2ToJson<T>(
  AppResponse2<T> data, {
  Map<String, dynamic> Function(T)? converter,
}) => json.encode(data.toJson(converter: converter));

class AppResponse2<T> {
  bool? success;
  String? successCode;
  String? message;
  T? data;
  RequestInformation? requestInformation;

  AppResponse2({
    this.successCode,
    this.success,
    this.data,
    this.message,
    this.requestInformation,
  });

  AppResponse2 copyWith({
    String? successCode,
    bool? success,
    T? data,
    String? message,
    RequestInformation? requestInformation,
  }) => AppResponse2(
    successCode: successCode ?? this.successCode,
    success: success ?? this.success,
    data: data ?? this.data,
    message: message ?? this.message,
    requestInformation: requestInformation ?? this.requestInformation,
  );

  factory AppResponse2.fromJson(
    Map<String, dynamic> json, {
    T Function(Map<String, dynamic>)? converter,
  }) => AppResponse2(
    successCode: json["successCode"],
    success: json["success"],
    data: json["data"] is T
        ? json["data"]
        : converter != null
        ? converter(json['data'])
        : null,
    message: json["message"],
    requestInformation: json["requestInformation"] == null
        ? null
        : RequestInformation.fromJson(json["requestInformation"]),
  );

  Map<String, dynamic> toJson({Map<String, dynamic> Function(T)? converter}) =>
      {
        "successCode": successCode,
        "success": success,
        "data": data is Map
            ? data
            : converter != null && data != null
            ? converter(data as T)
            : null,
        "message": message,
        "requestInformation": requestInformation?.toJson(),
      };
}

class RequestInformation {
  String? apiEndpoint;
  String? method;
  int? timestamp;
  RequestData? requestData;

  RequestInformation({
    this.apiEndpoint,
    this.method,
    this.timestamp,
    this.requestData,
  });

  RequestInformation.fromJson(Map<String, dynamic> json) {
    apiEndpoint = json['apiEndpoint'];
    method = json['method'];
    timestamp = json['timestamp'];
    requestData = json['requestData'] != null
        ? new RequestData.fromJson(json['requestData'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['apiEndpoint'] = this.apiEndpoint;
    data['method'] = this.method;
    data['timestamp'] = this.timestamp;
    if (this.requestData != null) {
      data['requestData'] = this.requestData!.toJson();
    }
    return data;
  }
}

class RequestData {
  String? loadType;
  String? timeframe;
  String? startDate;
  String? endDate;
  int? forDriverId;

  RequestData({
    this.loadType,
    this.timeframe,
    this.startDate,
    this.endDate,
    this.forDriverId,
  });

  RequestData.fromJson(Map<String, dynamic> json) {
    loadType = json['load_type'];
    timeframe = json['timeframe'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    forDriverId = json['for_driver_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['load_type'] = this.loadType;
    data['timeframe'] = this.timeframe;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['for_driver_id'] = this.forDriverId;
    return data;
  }
}
