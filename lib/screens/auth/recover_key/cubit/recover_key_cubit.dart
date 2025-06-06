import 'package:lpr_driver/lpr_driver.dart';

part 'recover_key_state.dart';

class RecoverKeyCubit extends Cubit<RecoverKeyState> {
  RecoverKeyCubit() : super(RecoverKeyState());

  void refresh(RecoverKeyState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  Future<void> onContinueTap(BuildContext context) async {
    if (validation(context)) {
      context.navigator.pushNamed(NewPasswordScreen.routeName);
    }
  }

  bool validation(BuildContext context) {
    String userIdError = "";
    if (state.userIdController.text.trim().isEmpty) {
      userIdError = context.l10n?.userIDISRequired ?? '';
    } else if (!state.userIdController.text.trim().isEmailValid()) {
      userIdError = context.l10n?.userIdIsInvalid ?? '';
    }
    refresh(state.copyWith(userIdError: userIdError));
    return userIdError.isEmpty;
  }
}
