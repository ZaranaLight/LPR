part of 'verify_otp_cubit.dart';


class VerifyOtpState extends Equatable {
  final bool loader;
  final String otpError;
  final String userEmail;
  final Duration resendTimerDuration;

  VerifyOtpState({
    Duration? resendTimerDuration,
    this.otpError = "",
    this.userEmail = "",
    this.loader = false,
  }) : resendTimerDuration = resendTimerDuration ?? Duration(seconds: 60);

  VerifyOtpState copyWith({
    bool? loader,
    String? otpError,
    String? userEmail,
    Duration? resendTimerDuration,
  }) {
    return VerifyOtpState(
      loader: loader ?? this.loader,
      otpError: otpError ?? this.otpError,
      userEmail: userEmail ?? this.userEmail,
      resendTimerDuration: resendTimerDuration ?? this.resendTimerDuration,
    );
  }

  @override
  List<Object> get props => [
    loader,
    otpError,
    userEmail,
    resendTimerDuration,
  ];
}
