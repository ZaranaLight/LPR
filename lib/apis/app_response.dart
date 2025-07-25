import 'package:lpr_driver/lpr_driver.dart';

AppResponse<T> appResponseFromJson<T>(
  String str, {
  T Function(Map<String, dynamic>)? converter,
}) => AppResponse.fromJson(json.decode(str), converter: converter);

String appResponseToJson<T>(
  AppResponse<T> data, {
  Map<String, dynamic> Function(T)? converter,
}) => json.encode(data.toJson(converter: converter));

class AppResponse<T> {
  bool? success;
  String? successCode;
  String? message;
  T? data;
  RequestInformation? requestInformation;

  AppResponse({
    this.successCode,
    this.success,
    this.data,
    this.message,
    this.requestInformation,
  });

  AppResponse copyWith({
    String? successCode,
    bool? success,
    T? data,
    String? message,
    RequestInformation? requestInformation,
  }) => AppResponse(
    successCode: successCode ?? this.successCode,
    success: success ?? this.success,
    data: data ?? this.data,
    message: message ?? this.message,
    requestInformation: requestInformation ?? this.requestInformation,
  );

  factory AppResponse.fromJson(
    Map<String, dynamic> json, {
    T Function(Map<String, dynamic>)? converter,
  }) => AppResponse(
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
  String apiEndpoint;
  String method;
  int timestamp;
  RequestData? requestData;

  RequestInformation({
    required this.apiEndpoint,
    required this.method,
    required this.timestamp,
    required this.requestData,
  });

  factory RequestInformation.fromJson(Map<String, dynamic> json) =>
      RequestInformation(
        apiEndpoint: json["apiEndpoint"],
        method: json["method"],
        timestamp: json["timestamp"],
        requestData: json["requestData"] == null
            ? null
            : RequestData.fromJson(json["requestData"]),
      );

  Map<String, dynamic> toJson() => {
    "apiEndpoint": apiEndpoint,
    "method": method,
    "timestamp": timestamp,
    "requestData": requestData?.toJson(),
  };
}

class RequestData {
  String? email;
  String? password;

  RequestData({this.email, this.password});

  factory RequestData.fromJson(Map<String, dynamic> json) =>
      RequestData(email: json["email"], password: json["password"]);

  Map<String, dynamic> toJson() => {"email": email, "password": password};
}
