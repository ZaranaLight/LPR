import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/dashboard/dashboard_screen.dart';

part 'new_password_state.dart';

class NewPasswordCubit extends Cubit<NewPasswordState> {
  NewPasswordCubit() : super(NewPasswordState());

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
      // Handle password change logic here
      context.navigator.pushNamed(DashboardScreen.routeName);
      // Optionally, you can show a success message or navigate to another screen
    }
  }

  bool validation(BuildContext context) {
    String newPwdError = "";
    String confirmPwdError = "";

    if (state.newPasswordController.text.trim().isEmpty) {
      newPwdError = context.l10n?.newPasswordIsRequired ?? '';
    }
    if (state.confirmPasswordController.text.trim().isEmpty) {
      confirmPwdError = context.l10n?.confirmPasswordIsRequired ?? '';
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
