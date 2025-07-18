import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/services/notification_service.dart';

class AuthenticationApi {
  static Future<AppResponse<LoginRes>?> loginWithEmailAPI({
    String? email,
    String? password,
  }) async {
    try {
      final fcmToken = await NotificationsService.getFCMToken();
      final Map<String, dynamic> body = {
        "email": email,
        "password": password,
        "fcm_token": fcmToken,
      };

      final response = await ApiService.postApi(
        url: EndPoints.login,
        body: body,
      );

      if (response != null) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          return appResponseFromJson<LoginRes>(
            response.body,
            converter: (e) => LoginRes.fromJson(e),
          );
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

  static Future<AppResponse?> changePasswordRequest({String? email}) async {
    try {
      final Map<String, dynamic> body = {"email": email};
      final response = await ApiService.postApi(
        url: EndPoints.changePasswordRequest,
        body: body,
      );
      if (response != null) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          return appResponseFromJson(response.body);
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

  static Future<AppResponse?> verifyPasswordOTP({
    String? otp,
    String? email,
  }) async {
    try {
      final Map<String, dynamic> body = {"otp": otp, "email": email};
      final response = await ApiService.postApi(
        url: EndPoints.verifyPasswordOTP,
        body: body,
        ignoreTokenExpire: true,
      );
      if (response != null) {
        if (response.statusCode == 200 ||
            response.statusCode == 201 ||
            response.statusCode == 401) {
          return appResponseFromJson(response.body);
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

  static Future<AppResponse?> changePasswordAPI({
    String? email,
    otp,
    password,
  }) async {
    try {
      final Map<String, dynamic> body = {
        "otp": otp,
        "email": email,
        "password": password,
      };
      final response = await ApiService.postApi(
        url: EndPoints.changePassword,
        body: body,
        ignoreTokenExpire: true,
      );
      if (response != null) {
        if (response.statusCode == 200 ||
            response.statusCode == 201 ||
            response.statusCode == 401) {
          return appResponseFromJson(response.body);
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }
}
