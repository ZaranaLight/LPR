import 'package:lpr_driver/lpr_driver.dart';
import 'package:http/http.dart' as http;
import 'dart:io' show Platform;

class ApiService {
  static Future<http.Response?> getApi({
    required String url,
    Map<String, String>? header,
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      queryParams ??= {};
      String updatedUrl = url;
      queryParams.removeWhere(
        (key, value) => value == null || value.toString().isEmpty,
      );
      queryParams = queryParams.map(
        (key, value) => MapEntry(key, value.toString()),
      );
      if (queryParams.isNotEmpty) {
        updatedUrl = "$url?${Uri(queryParameters: queryParams).query}";
      }
      header = header ?? appHeader();
      debugPrint("Url = $url");
      debugPrint("Header = $header");
      final response = await http.get(Uri.parse(updatedUrl), headers: header);
      bool isExpired = await isTokenExpire(response);
      handleError(response);
      if (!isExpired) {
        return response;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static Future<http.Response?> postApi({
    required String url,
    Map<String, String>? header,
    dynamic body,
    bool ignoreTokenExpire = false,
  }) async {
    try {
      header = header ?? appHeader();
      header.addAll({
        "Content-Type": "application/json",
        "client-platform": Platform.isAndroid ? "android" : "ios",
      });
      debugPrint("Url = $url");
      debugPrint("Header = $header");
      debugPrint("Body = $body");

      if (body is Map) {
        body = jsonEncode(body);
      }
      final response = await http.post(
        Uri.parse(url),
        headers: header,
        body: body,
      );
      bool isExpired = false;
      if (!ignoreTokenExpire) {
        isExpired = await isTokenExpire(response);
      }
      handleError(response);
      if (!isExpired) {
        return response;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static Future<http.Response?> putApi({
    required String url,
    Map<String, String>? header,
    dynamic body,
  }) async {
    try {
      header = header ?? appHeader();
      header.addAll({
        "Content-Type": "application/json",
        "client-platform": Platform.isAndroid ? "android" : "ios",
      });
      debugPrint("Url = $url");
      debugPrint("Header = $header");
      debugPrint("Body = $body");

      if (body is Map) {
        body = jsonEncode(body);
      }
      final response = await http.put(
        Uri.parse(url),
        headers: header,
        body: body,
      );
      bool isExpired = await isTokenExpire(response);
      handleError(response);
      if (!isExpired) {
        return response;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static Future<http.Response?> patchApi({
    required String url,
    Map<String, String>? header,
    dynamic body,
  }) async {
    try {
      header = header ?? appHeader();
      header.addAll({
        "Content-Type": "application/json",
        "client-platform": Platform.isAndroid ? "android" : "ios",
      });
      debugPrint("Url = $url");
      debugPrint("Header = $header");
      debugPrint("Body = $body");

      if (body is Map) {
        body = jsonEncode(body);
      }
      final response = await http.patch(
        Uri.parse(url),
        headers: header,
        body: body,
      );
      bool isExpired = await isTokenExpire(response);
      handleError(response);
      if (!isExpired) {
        return response;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static Future<http.Response?> deleteApi({
    required String url,
    Map<String, String>? header,
    dynamic body,
  }) async {
    try {
      header = header ?? appHeader();
      header.addAll({
        "Content-Type": "application/json",
        "client-platform": Platform.isAndroid ? "android" : "ios",
      });
      debugPrint("Url = $url");
      debugPrint("Header = $header");
      debugPrint("Body = $body");

      if (body is Map) {
        body = jsonEncode(body);
      }
      final response = await http.delete(
        Uri.parse(url),
        headers: header,
        body: body,
      );
      bool isExpired = await isTokenExpire(response);
      handleError(response);
      if (!isExpired) {
        return response;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static Map<String, String> appHeader() {
    if (PrefService.getString(PrefKeys.tokens).isEmpty) {
      return {};
    } else {
      final str = PrefService.getString(PrefKeys.tokens);
      final typeStr = PrefService.getString(PrefKeys.tokenType);
      return {"Authorization": "$typeStr $str"};
    }
  }

  static Future<bool> isTokenExpire(http.Response response) async {
    if (response.statusCode == 401) {
      await logoutUser();
      navigatorKey.currentState?.pushNamedAndRemoveUntil(
        LoginScreen.routeName,
        (value) => true,
      );
      return true;
    } else {
      return false;
    }
  }

  static void handleError(http.Response response) async {
    try {
      final model = appResponseFromJson(response.body);
      if (model.success == false) {
        showErrorMsg(model.message ?? "Error");
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
