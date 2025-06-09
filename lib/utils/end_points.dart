class EndPoints {
  static const domain =
      "http://lpr-production-lb-02-683325853.us-east-1.elb.amazonaws.com/backend/";
  static const baseUrl = "${domain}api/v2/";

  /// ------------------------------------ Authentications ----------------------------------------
  static const loginEmail = "${baseUrl}auth/login-otp";
  static const verifyLoginOtp = "${baseUrl}auth/verify-login-otp";
  static const changePasswordRequest = "${baseUrl}auth/change-password-request";
  static const changePassword = "${baseUrl}auth/change-password";
}
