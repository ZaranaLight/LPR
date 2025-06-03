import 'package:lpr_driver/lpr_driver.dart';

part 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit() : super(ChangePasswordState());

  void refresh(ChangePasswordState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void onNewPasswordChanged(String value) {
    refresh(state.copyWith(newPassword: value));
  }

  void onConfirmPasswordChanged(String value) {
    refresh(state.copyWith(confirmPassword: value));
  }

  void onPwdVisibilityChanged() {
    refresh(state.copyWith(hidePwd: !state.hidePwd));
  }

  void onConPwdVisibilityChanged() {
    refresh(state.copyWith(hideConPwd: !state.hideConPwd));
  }

  Future<void> onChangeTap(BuildContext context) async {
    if (validation(context)) {
      context.navigator.pop();
    }
  }

  bool validation(BuildContext context) {
    String newPwdError = "";
    String confirmPwdError = "";

    if (state.newPasswordController.text.trim().isEmpty) {
      newPwdError = context.l10n?.newPasswordIsRequired ?? '';
    } else if (state.newPasswordController.text.length < 8) {
      newPwdError = context.l10n?.passwordLengthError ?? '';
    }
    if (state.confirmPasswordController.text.trim().isEmpty) {
      confirmPwdError = context.l10n?.confirmPasswordIsRequired ?? '';
    } else if (state.confirmPasswordController.text.length < 8) {
      confirmPwdError = context.l10n?.passwordLengthError ?? '';
    } else if (state.newPasswordController.text !=
        state.confirmPasswordController.text) {
      confirmPwdError = context.l10n?.passwordsDoNotMatch ?? '';
    }

    refresh(
      state.copyWith(
        newPwdError: newPwdError,
        confirmPwdError: confirmPwdError,
      ),
    );

    return newPwdError.isEmpty && confirmPwdError.isEmpty;
  }
}
