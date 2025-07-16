import 'package:lpr_driver/lpr_driver.dart';

part 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit(changePasswordData) : super(ChangePasswordState()) {
    refresh(
      state.copyWith(
        userEmail: changePasswordData?[0],
        userOTP: changePasswordData[1],
      ),
    );
  }

  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  void refresh(ChangePasswordState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void onPwdVisibilityChanged() {
    refresh(state.copyWith(hidePwd: !state.hidePwd));
  }

  void onConPwdVisibilityChanged() {
    refresh(state.copyWith(hideConPwd: !state.hideConPwd));
  }

  Future<void> onTapChangePassword(BuildContext context) async {
    if (validation(context)) {
      try {
        refresh(state.copyWith(loader: true));
        final model = await AuthenticationApi.changePasswordAPI(
          email: state.userEmail,
          otp: state.userOTP,
          password: newPasswordController.text.trim(),
        );

        if (model != null && model.success == true && context.mounted) {
          context.navigator.pushReplacementNamed(SettingsScreen.routeName);
        }
      } catch (e, stack) {
        showCatchToast(e.toString(), e, stack);
      }
      refresh(state.copyWith(loader: false));
    }
  }

  bool validation(BuildContext context) {
    String newPwdError = "";
    String confirmPwdError = "";

    if (newPasswordController.text.trim().isEmpty) {
      newPwdError = context.l10n?.pleaseEnterNewPassword ?? '';
    } else if (!newPasswordController.text.trim().isValidPassword()) {
      newPwdError = context.l10n?.pleaseEnterValidNewPassword ?? '';
    }
    if (confirmPasswordController.text.trim().isEmpty) {
      confirmPwdError = context.l10n?.pleaseEnterConfirmNewPassword ?? '';
    } else if (newPasswordController.text.trim() != confirmPasswordController.text.trim()) {
      confirmPwdError = context.l10n?.newPasswordAndConfirmNewPasswordIsntMatching ?? '';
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
