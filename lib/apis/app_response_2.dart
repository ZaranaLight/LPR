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
    data: json["data"] is T ? json["data"] : converter != null ? converter(json['data']) : null,
    message: json["message"],
    requestInformation: json["requestInformation"] == null ? null : RequestInformation.fromJson(json["requestInformation"]),
  );

  Map<String, dynamic> toJson({Map<String, dynamic> Function(T)? converter}) => {
    "successCode": successCode,
    "success": success,
    "data": data is Map ? data : converter != null && data != null ? converter(data as T) : null,
    "message": message,
    "requestInformation": requestInformation?.toJson(),
  };
}

class RequestInformation {
  String? apiEndpoint;
  String? method;
  int? timestamp;
  dynamic requestData;

  RequestInformation({
    this.apiEndpoint,
    this.method,
    this.timestamp,
    this.requestData,
  });

  factory RequestInformation.fromJson(Map<String, dynamic> json) => RequestInformation(
    apiEndpoint: json['apiEndpoint'],
    method: json['method'],
    timestamp: json['timestamp'],
    requestData: json["requestData"],
  );

  Map<String, dynamic> toJson() => {
    "apiEndpoint": apiEndpoint,
    "method": method,
    "timestamp": timestamp,
    "requestData": requestData,
  };
}
