import 'package:lpr_driver/lpr_driver.dart';

part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit(String userEmailID) : super(OtpState()) {
    refresh(state.copyWith(userEmailID: userEmailID));
  }

  void refresh(OtpState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  Future<void> onResendCodeTap(BuildContext context) async {
    await resendCodeAPI(context);
  }

  Future<void> resendCodeAPI(BuildContext context) async {
    try {
      refresh(state.copyWith(loader: true));
      final model = await AuthenticationApi.changePasswordRequest(
        email: state.userEmailID,
      );

      if (model != null && model.success == true && context.mounted) {
        showSuccessToast(model.message ?? "");
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    refresh(state.copyWith(loader: false));
  }

  Future<void> onVerifyTap(BuildContext context) async {
    if (validation(context)) {
      await verifyPasswordOTP(context);
    }
  }

  Future<void> verifyPasswordOTP(BuildContext context) async {
    try {
      refresh(state.copyWith(loader: true));
      final model = await AuthenticationApi.verifyPasswordOTP(
        otp: state.otpStr,
        email: state.userEmailID,
      );
      if (model != null && model.success == true && context.mounted) {
        showSuccessToast(model.message ?? "");
        context.navigator.pushNamed(
          NewPasswordScreen.routeName,
          arguments: {"email": state.userEmailID, "otp": state.otpStr},
        );
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    refresh(state.copyWith(loader: false));
  }

  void onOtpChanged(String value) {
    refresh(state.copyWith(isOTPValidate: value.length == 6));
    refresh(state.copyWith(otpStr: value.length == 6 ? value : ""));
  }

  bool validation(BuildContext context) {
    String otpError = "";
    if (state.otpStr.isEmpty) {
      otpError = context.l10n?.otpIsRequired ?? '';
    }
    refresh(state.copyWith(otpError: otpError));

    return otpError.isEmpty;
  }
}
