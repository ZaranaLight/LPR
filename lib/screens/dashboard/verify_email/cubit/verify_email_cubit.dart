import 'package:lpr_driver/lpr_driver.dart';

part 'verify_email_state.dart';

class VerifyEmailCubit extends Cubit<VerifyEmailState> {
  VerifyEmailCubit() : super(const VerifyEmailState());

  TextEditingController emailController = TextEditingController();

  void refresh(VerifyEmailState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  Future<void> onTapVerifyEmail(BuildContext context) async {
    if (validation(context)) {
      try {
        refresh(state.copyWith(loader: true));
        final model = await AuthenticationApi.changePasswordRequest(
          email: emailController.text.trim(),
        );

        if (model != null && model.success == true && context.mounted) {
          context.navigator.pushNamed(
            OtpVerifyScreen.routeName,
            arguments: emailController.text.trim(),
          );
        }
      } catch (e, stack) {
        showCatchToast(e.toString(), e, stack);
      }
      refresh(state.copyWith(loader: false));
    }
  }

  bool validation(BuildContext context) {
    String emailError = "";

    if (emailController.text.trim().isEmpty) {
      emailError = context.l10n?.pleaseEnterEmailAddress ?? '';
    } else if (!emailController.text.trim().isEmailValid()) {
      emailError = context.l10n?.pleaseEnterValidEmailAddress ?? '';
    }

    refresh(
      state.copyWith(
        emailError: emailError,
      ),
    );

    return emailError.isEmpty;
  }
}
