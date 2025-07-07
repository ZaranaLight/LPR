import 'package:lpr_driver/apis/app_response_2.dart';
import 'package:lpr_driver/apis/models/trip_stops_list_model.dart';
import 'package:lpr_driver/lpr_driver.dart';

class MyTripsApi {
  static Future<AppResponse2<MyTripsModelClass>?> getMyTripsAPI({
    String? loadType,
    String? timeFrame,
    String? startDate,
    String? endDate,
  }) async {
    try {
      final body = {
        "load_type": loadType,
        "timeframe": timeFrame,
        "start_date": startDate,
        "end_date": endDate,
      };
      final response = await ApiService.postApi(
        url: EndPoints.myTripsApi,
        body: body,
      );
      print(response?.statusCode);
      debugPrint(response?.body);
      if (response != null) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          return appResponse2FromJson<MyTripsModelClass>(
            response.body,
            converter: (e) => MyTripsModelClass.fromJson(e),
          );
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

  static Future<AppResponse2?> updateTripStatus({
    int? routeRecordId,
    int? driverId,
    String? status,
    double? latitude,
    double? longitude,
    String? timestamp,
  }) async {
    try {
      final body = {
        "route_record_id": routeRecordId,
        "driver_id": driverId,
        "status": status,
        "current_location": {
          "latitude": latitude,
          "longitude": longitude,
          "timestamp": timestamp,
        },
      };
      final response = await ApiService.patchApi(
        url: EndPoints.updateTripStatusApi,
        body: body,
      );
      print(response?.statusCode);
      debugPrint(response?.body);
      if (response != null) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          return appResponse2FromJson(response.body);
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

  static Future<AppResponse2?> updateTripStudentStatus({
    int? routeRecordId,
    int? stopId,
    int? studentId,
    String? status,
    double? latitude,
    double? longitude,
    String? timestamp,
  }) async {
    try {
      final body = {
        "route_record_id": routeRecordId,
        "stop_id": stopId,
        "student_id": studentId,
        "timestamp": timestamp,
        "status": status,
        "current_location": {
          "latitude": latitude,
          "longitude": longitude,
        },
      };
      final response = await ApiService.patchApi(
        url: EndPoints.updateTripStatusApi,
        body: body,
      );
      print(response?.statusCode);
      debugPrint(response?.body);
      if (response != null) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          return appResponse2FromJson<MyTripsModelClass>(
            response.body,
            converter: (e) => MyTripsModelClass.fromJson(e),
          );
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

  static Future<AppResponse2<TripStopData>?> getTripStops({
    int? routeRecordId,
  }) async {
    try {
      final body = {
        "route_record_id": routeRecordId,
      };
      final response = await ApiService.getApi(
        url: EndPoints.listTripStopsApi,
        queryParams: body,
      );
      print(response?.statusCode);
      debugPrint(response?.body);
      if (response != null) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          return appResponse2FromJson<TripStopData>(
            response.body,
            converter: (e) => TripStopData.fromJson(e),
          );
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

}
