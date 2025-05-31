import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/auth/recover_key/recover_key_screen.dart';

part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit() : super(OtpState());

  void refresh(OtpState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  Future<void> onVerifyTap(BuildContext context) async {
    if (validation(context)) {
      context.navigator.pushNamed(RecoverKeyScreen.routeName);
    }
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
