import 'package:lpr_driver/lpr_driver.dart';

part 'new_password_state.dart';

class NewPasswordCubit extends Cubit<NewPasswordState> {
  NewPasswordCubit({String? email, String? otp}) : super(NewPasswordState()) {
    refresh(state.copyWith(email: email, otp: otp));
  }

  void refresh(NewPasswordState state) {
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

  Future<void> onSaveTap(BuildContext context) async {
    if (validation(context)) {
      await changePasswordApi(context);
    }
  }

  Future<void> changePasswordApi(BuildContext context) async {
    try {
      refresh(state.copyWith(loader: true));
      final model = await AuthenticationApi.changePasswordAPI(
        email: state.email,
        otp: state.otp,
        password: state.newPasswordController.text,
      );

      if (model != null && model.success == true && context.mounted) {
        context.navigator.pushNamedAndRemoveUntil(
          LoginScreen.routeName,
          (value) => false,
        );
        showSuccessToast(model.message ?? "");
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    refresh(state.copyWith(loader: false));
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
