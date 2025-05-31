import 'package:lpr_driver/lpr_driver.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(SettingsState());

  void refresh(SettingsState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }
}
