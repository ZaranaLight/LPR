import 'package:lpr_driver/lpr_driver.dart';

class EndPoints {
  // static const domain = "http://lpr-production-lb-02-683325853.us-east-1.elb.amazonaws.com/backend/";
  static const domain = "https://api.lprstudenttransport.com/backend/";
  static const webSocketDomain = "wss://api.lprstudenttransport.com:6001";
  static const baseUrl = "${domain}api/v2/";

  /// ------------------------------------ Authentications ----------------------------------------
  static const login = "${baseUrl}auth/login";
  static const verifyLoginOtp = "${baseUrl}auth/verify-login-otp";
  static const changePasswordRequest = "${baseUrl}auth/change-password-request";
  static const verifyPasswordOTP = "${baseUrl}auth/verify-password-otp";
  static const changePassword = "${baseUrl}auth/change-password";

  //================== Web Socket Driver Connection
  static final driverWebSocket = "$webSocketDomain?auth_token=${PrefService.getString(PrefKeys.tokens)}";

  //================== App Settings
  static const appSettings = "${baseUrl}app/mobile-settings";
  static const privacyPolicy = "${baseUrl}app/mobile-app-privacy-policy";
  static const termsConditions = "${baseUrl}app/mobile-app-terms-conditions";

  //================== Dashboard
  static const myTripsApi = "${baseUrl}routes/listForDriver";

  //================== Trip Detail
  static const updateTripStatusApi = "${baseUrl}routes/statusForDriver";

  //================== Trip Map And Stop List
  static const updateStudentStatusApi = "${baseUrl}routes/studentStatusForDriver";
  static const listTripStopsApi = "${baseUrl}routes/listStopsByRouteForDriver";
}
