import 'package:lpr_driver/lpr_driver.dart';

part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit() : super(OtpState());

  void refresh(OtpState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  Future<void> onVerifyTap(BuildContext context) async {
    var token = PrefService.getString(PrefKeys.tokens);

    print('token--- R${token}');
    if (validation(context)) {
      await verifyLoginOTP(context);
      // context.navigator.pushReplacementNamed(DashboardScreen.routeName);
    }
  }

  Future<void> verifyLoginOTP(BuildContext context) async {
    try {
      refresh(state.copyWith(loader: true));
      final model = await AuthenticationApi.verifyLoginOTP(otp: state.otpStr);
      if (model != null) {
        if (context.mounted) {
          // context.navigator.pushReplacementNamed(DashboardScreen.routeName);
          context.navigator.pushNamed(NewPasswordScreen.routeName);
          showSuccessToast(model.message ?? "");
        }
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
