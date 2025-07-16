import 'package:lpr_driver/lpr_driver.dart';

part 'verify_otp_state.dart';

class VerifyOtpCubit extends Cubit<VerifyOtpState> {
  VerifyOtpCubit(String? userEmail) : super(VerifyOtpState()) {
    startTimer();

    refresh(
      state.copyWith(
        userEmail: userEmail,
      ),
    );
  }

  Timer? timer;
  TextEditingController otpController = TextEditingController();

  void refresh(VerifyOtpState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  @override
  Future<void> close() {
    timer?.cancel();
    return super.close();
  }

  void startTimer() {
    timer?.cancel();

    refresh(state.copyWith(
      resendTimerDuration: Duration(seconds: 60),
    ));

    timer = Timer.periodic(const Duration(seconds: 1), (_) => addTime());
  }

  void addTime() {
    final seconds = state.resendTimerDuration.inSeconds - 1;
    if (seconds < 0) {
      timer?.cancel();
    } else {
      refresh(state.copyWith(
        resendTimerDuration: Duration(seconds: seconds),
      ));
    }
  }

  Future<void> resendOTP(BuildContext context) async {
    if(state.loader) return;
    try {
      refresh(state.copyWith(loader: true));
      final model = await AuthenticationApi.changePasswordRequest(
        email: state.userEmail,
      );

      if (model != null && model.success == true && context.mounted) {
        showSuccessToast(model.message ?? "");
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    refresh(state.copyWith(loader: false));
    startTimer();
  }

  Future<void> onTapVerifyOTP(BuildContext context) async {
    if (validation(context)) {
      try {
        refresh(state.copyWith(loader: true));
        final model = await AuthenticationApi.verifyPasswordOTP(
          email: state.userEmail,
          otp: otpController.text.trim(),
        );

        if (model != null && model.success == true && context.mounted) {
          context.navigator.pushNamed(
            ChangePasswordScreen.routeName,
            arguments: [
              state.userEmail,
              otpController.text.trim(),
            ],
          );
        }
      } catch (e, stack) {
        showCatchToast(e.toString(), e, stack);
      }
      refresh(state.copyWith(loader: false));
    }
  }

  bool validation(BuildContext context) {
    String otpError = "";

    if (otpController.text.trim().isEmpty) {
      otpError = context.l10n?.pleaseEnterOTP ?? '';
    }

    refresh(
      state.copyWith(
        otpError: otpError,
      ),
    );

    return otpError.isEmpty;
  }
}
