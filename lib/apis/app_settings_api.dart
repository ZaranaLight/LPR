import 'package:lpr_driver/apis/app_response_2.dart';
import 'package:lpr_driver/lpr_driver.dart';

class AppSettingsApi {
  static Future<AppResponse2<AppSettingsModel>?> getAppSettings() async {
    try {
      final response = await ApiService.getApi(url: EndPoints.appSettings);
      if (response != null) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          return appResponse2FromJson<AppSettingsModel>(
            response.body,
            converter: (e) => AppSettingsModel.fromJson(e),
          );
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

  static Future<AppResponse2<PrivacyPolicyModel>?> getPrivacyPolicies() async {
    try {
      final response = await ApiService.getApi(url: EndPoints.privacyPolicy);
      if (response != null) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          return appResponse2FromJson<PrivacyPolicyModel>(
            response.body,
            converter: (e) => PrivacyPolicyModel.fromJson(e),
          );
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

  static Future<AppResponse2<TermsOfUseModel>?> getTermsOfUse() async {
    try {
      final response = await ApiService.getApi(url: EndPoints.termsConditions);
      if (response != null) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          return appResponse2FromJson<TermsOfUseModel>(
            response.body,
            converter: (e) => TermsOfUseModel.fromJson(e),
          );
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

}
