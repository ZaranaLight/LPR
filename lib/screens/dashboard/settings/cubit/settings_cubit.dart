import 'package:lpr_driver/lpr_driver.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(SettingsState());

  void refresh(SettingsState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void onLogoutTap(BuildContext context) {
    clearLocalData();
    context.navigator.pushNamedAndRemoveUntil(
      LoginScreen.routeName,
      (value) => false,
    );
  }

  Future<void> clearLocalData() async {
    await PrefService.removeKey(PrefKeys.tokens);
    await PrefService.removeKey(PrefKeys.tokenType);
    await PrefService.removeKey(PrefKeys.userData);
    await PrefService.removeKey(PrefKeys.localLanguage);
  }
}
