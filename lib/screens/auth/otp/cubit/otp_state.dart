part of 'otp_cubit.dart';

class OtpState extends Equatable {
  final String otpStr;
  final bool isOTPValidate;
  final bool loader;

  const OtpState({
    this.otpStr = "",
    this.isOTPValidate = false,
    this.loader = false,
  });

  OtpState copyWith({String? otpStr, bool? isOTPValidate, bool? loader}) {
    return OtpState(
      otpStr: otpStr ?? this.otpStr,
      isOTPValidate: isOTPValidate ?? this.isOTPValidate,
      loader: loader ?? this.loader,
    );
  }

  @override
  List<Object> get props => [otpStr, isOTPValidate, loader];
}
