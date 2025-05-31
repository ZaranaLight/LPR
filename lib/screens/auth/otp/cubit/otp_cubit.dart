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

  }
  void onOtpChanged(String value) {
    refresh(state.copyWith(isOTPValidate: value.length == 6));
  }

}
