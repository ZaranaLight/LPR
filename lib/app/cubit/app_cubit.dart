import 'package:lpr_driver/apis/models/setting_models.dart';
import 'package:lpr_driver/apis/app_settings_api.dart';
import 'package:lpr_driver/lpr_driver.dart';

part 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(AppState()) {
    init();
  }

  void init() {
    final local = getLanStrToLocale(
      PrefService.getString(PrefKeys.localLanguage),
    );
    emit(state.copyWith(locale: local));
    callApis();
  }

  /// Initializes Language and other settings
  Future<void> changeLanguage(Locale locale) async {
    emit(state.copyWith(locale: locale));
    await PrefService.set(PrefKeys.localLanguage, getLanLocaleToStr(locale));
  }

  Locale getLanStrToLocale(String lan) {
    if (lan.isEmpty) {
      return const Locale("en", "US");
    }
    String lanCode = lan.split('_').first;
    String countryCode = lan.split('_').last;
    return Locale(lanCode, countryCode);
  }

  String getLanLocaleToStr(Locale locale) {
    return "${locale.languageCode}_${locale.countryCode}";
  }

  Future<void> callApis() async {
    final appSettings = await AppSettingsApi.getAppSettings();

    await PrefService.set(PrefKeys.amStopWaitingTime, appSettings?.data?.amStopWaitingTimeMins?.toInt());
    await PrefService.set(PrefKeys.pmStopWaitingTime, appSettings?.data?.pmStopWaitingTimeMins?.toInt());
  }
}
