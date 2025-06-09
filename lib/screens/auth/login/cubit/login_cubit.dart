import 'package:lpr_driver/lpr_driver.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginState());

  void refresh(LoginState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void onPwdVisibilityChanged() {
    refresh(state.copyWith(hidePwd: !state.hidePwd));
  }

  void onTapLoginTap(BuildContext context) async {
    if (validation(context)) {
      context.navigator.pushReplacementNamed(DashboardScreen.routeName);
    }
  }

  bool validation(BuildContext context) {
    String userIdError = "";
    String passwordError = "";

    if (state.userIdController.text.trim().isEmpty) {
      userIdError = context.l10n?.userIDISRequired ?? '';
    } else if (!state.userIdController.text.trim().isEmailValid()) {
      userIdError = context.l10n?.userIdIsInvalid ?? '';
    }
    if (state.passwordController.text.trim().isEmpty) {
      passwordError = context.l10n?.passwordISRequired ?? '';
    } else if (state.passwordController.text.length < 8) {
      passwordError = context.l10n?.passwordLengthError ?? '';
    }

    refresh(state.copyWith(userIdError: userIdError, pwdError: passwordError));

    return userIdError.isEmpty && passwordError.isEmpty;
  }
}
