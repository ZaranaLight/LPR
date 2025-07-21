part of 'change_password_cubit.dart';


class ChangePasswordState extends Equatable {
  final String newPwdError;
  final String confirmPwdError;
  final String userEmail;
  final String userOTP;
  final bool loader;
  final bool hidePwd;
  final bool hideConPwd;

  const ChangePasswordState({
    this.newPwdError = "",
    this.confirmPwdError = "",
    this.userEmail = "",
    this.userOTP = "",
    this.loader = false,
    this.hidePwd = true,
    this.hideConPwd = true,
  });

  ChangePasswordState copyWith({
    bool? loader,
    bool? hidePwd,
    bool? hideConPwd,
    String? newPwdError,
    String? confirmPwdError,
    String? userEmail,
    String? userOTP,
  }) {
    return ChangePasswordState(
      loader: loader ?? this.loader,
      hidePwd: hidePwd ?? this.hidePwd,
      hideConPwd: hideConPwd ?? this.hideConPwd,
      newPwdError: newPwdError ?? this.newPwdError,
      confirmPwdError: confirmPwdError ?? this.confirmPwdError,
      userEmail: userEmail ?? this.userEmail,
      userOTP: userOTP ?? this.userOTP,
    );
  }

  @override
  List<Object> get props => [
    loader,
    hidePwd,
    hideConPwd,
    newPwdError,
    confirmPwdError,
    userEmail,
    userOTP,
  ];
}
