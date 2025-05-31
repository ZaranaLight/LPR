part of 'new_password_cubit.dart';

class NewPasswordState extends Equatable {
  final TextEditingController newPasswordController;
  final TextEditingController confirmPasswordController;
  final String newPwdError;
  final String confirmPwdError;
  final bool loader;
  final bool hidePwd;
  final bool hideConPwd;

  NewPasswordState({
    String? newPassword,
    String? confirmPassword,
    this.newPwdError = "",
    this.confirmPwdError = "",
    this.loader = false,
    this.hidePwd = false,
    this.hideConPwd = false,
  }) : newPasswordController = TextEditingController(text: newPassword),
       confirmPasswordController = TextEditingController(text: confirmPassword);

  NewPasswordState copyWith({
    bool? loader,
    bool? hidePwd,
    bool? hideConPwd,
    String? newPassword,
    String? confirmPassword,
    String? newPwdError,
    String? confirmPwdError,
  }) {
    return NewPasswordState(
      loader: loader ?? this.loader,
      hidePwd: hidePwd ?? this.hidePwd,
      hideConPwd: hideConPwd ?? this.hideConPwd,
      newPassword: newPassword ?? newPasswordController.text,
      confirmPassword: confirmPassword ?? confirmPasswordController.text,
      newPwdError: newPwdError ?? this.newPwdError,
      confirmPwdError: confirmPwdError ?? this.confirmPwdError,
    );
  }

  @override
  List<Object> get props => [
    loader,
    hidePwd,
    hideConPwd,
    newPasswordController.text,
    confirmPasswordController.text,
    newPwdError,
    confirmPwdError,
  ];
}
