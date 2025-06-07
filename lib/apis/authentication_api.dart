import 'package:lpr_driver/lpr_driver.dart';

class AuthenticationApi {
  static Future<AppResponse<LoginRes>?> loginWithEmailAPI({
    String? email,
    String? password,
  }) async {
    try {
      final Map<String, dynamic> body = {"email": email, "password": password};

      final response = await ApiService.postApi(
        url: EndPoints.loginEmail,
        body: body,
      );

      if (response != null) {
        print("Response: ${response.body}");
        if (response.statusCode == 200 || response.statusCode == 201) {
          return appResponseFromJson<LoginRes>(
            response.body,
            converter: (e) => LoginRes.fromJson(e),
          );
        }
      }
    } catch (e, stack) {
      print("Login Error2: $e");
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

  static Future<AppResponse?> verifyLoginOTP({String? otp}) async {
    try {
      final Map<String, dynamic> body = {"otp": otp};
      final response = await ApiService.postApi(
        url: EndPoints.verifyLoginOtp,
        body: body,
      );
      if (response != null) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          // return appResponseFromJson<LoginRes>(
          //   response.body,
          //   converter: (e) => LoginRes.fromJson(e),
          // );
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

  static Future<AppResponse?> changePasswordAPI({String? email}) async {
    try {
      final Map<String, dynamic> body = {"email": email};
      final response = await ApiService.postApi(
        url: EndPoints.changePasswordRequest,
        body: body,
      );
      if (response != null) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          // return appResponseFromJson<LoginRes>(
          //   response.body,
          //   converter: (e) => LoginRes.fromJson(e),
          // );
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
        print("changePasswordRequest Response: ${response.body}");
        if (response.statusCode == 200 || response.statusCode == 201) {
          // return appResponseFromJson<LoginRes>(
          //   response.body,
          //   converter: (e) => LoginRes.fromJson(e),
          // );
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }
}
