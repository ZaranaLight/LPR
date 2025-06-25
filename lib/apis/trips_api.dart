import 'package:lpr_driver/apis/app_response_2.dart';
import 'package:lpr_driver/lpr_driver.dart';

class MyTripsApi {
  static Future<AppResponse2<MyTripsModelClass>?> getMyTripsAPI(
      {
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
      print(response?.body);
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
}
