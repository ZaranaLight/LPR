part of 'login_cubit.dart';

class LoginState extends Equatable {
  LoginState({
    this.loader = false,
    this.userIdError = "",
    this.pwdError = "",
    this.hidePwd = false,
    String? userIdText,
    passwordText,
  }) : userIdController = TextEditingController(text: userIdText),
       passwordController = TextEditingController(text: passwordText);

  final TextEditingController userIdController;
  final TextEditingController passwordController;
  final String userIdError;
  final String pwdError;
  final bool loader;
  final bool hidePwd;


  LoginState copyWith({
    bool? loader,
    String? userIdText,
    String? passwordText,
    String? userIdError,
    String? pwdError,
    bool? hidePwd,
  }) {
    return LoginState(
      loader: loader ?? this.loader,
      userIdText: userIdText ?? userIdController.text,
      passwordText: passwordText ?? passwordController.text,
      hidePwd: hidePwd ?? this.hidePwd,
      userIdError: userIdError ?? this.userIdError,
      pwdError: pwdError ?? this.pwdError,
    );
  }

  @override
  List<Object> get props => [
    loader,
    userIdController.text,
    passwordController.text,
    hidePwd,
    userIdError,
    pwdError,
  ];
}
