import 'package:lpr_driver/lpr_driver.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginState(
    userIdText: "rupeshoffice6@gmail.com",
    passwordText: "\$?T2VVwjn??5",
  ));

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
      await loginWithEmail(context);
    }
  }

  Future<void> loginWithEmail(BuildContext context) async {
    try {
      refresh(state.copyWith(loader: true));
      final model = await AuthenticationApi.loginWithEmailAPI(
        email: state.userIdController.text,
        password: state.passwordController.text,
      );

      if (model != null && model.success == true) {
        await PrefService.set(
          PrefKeys.tokens,
          model.data?.securityInformation?.token,
        );
        await PrefService.set(
          PrefKeys.tokenType,
          model.data?.securityInformation?.tokenType,
        );

        showSuccessToast(model.message ?? "");
        if (context.mounted) {
          context.navigator.pushReplacementNamed(DashboardScreen.routeName);
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    emit(state.copyWith(loader: false));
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
    } else if (!state.passwordController.text.isValidPassword()) {
      passwordError = context.l10n?.passwordValidation ?? '';
    }

    refresh(state.copyWith(userIdError: userIdError, pwdError: passwordError));

    return userIdError.isEmpty && passwordError.isEmpty;
  }
}
