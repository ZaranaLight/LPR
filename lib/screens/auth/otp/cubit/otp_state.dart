part of 'otp_cubit.dart';

class OtpState extends Equatable {
  final String otpStr;
  final String userEmailID;
  final String otpError;
  final bool isOTPValidate;
  final bool loader;

  const OtpState({
    this.otpStr = "",
    this.otpError = "",
    this.userEmailID = "",
    this.isOTPValidate = false,
    this.loader = false,
  });

  OtpState copyWith({
    String? otpStr,
    String? userEmailID,
    bool? isOTPValidate,
    bool? loader,
    otpError,
  }) {
    return OtpState(
      otpStr: otpStr ?? this.otpStr,
      userEmailID: userEmailID ?? this.userEmailID,
      otpError: otpError ?? this.otpError,
      isOTPValidate: isOTPValidate ?? this.isOTPValidate,
      loader: loader ?? this.loader,
    );
  }

  @override
  List<Object> get props => [
    otpStr,
    userEmailID,
    otpError,
    isOTPValidate,
    loader,
  ];
}
