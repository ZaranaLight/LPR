part of 'verify_email_cubit.dart';

class VerifyEmailState extends Equatable {
  final String emailError;
  final bool loader;

  const VerifyEmailState({
    this.emailError = "",
    this.loader = false,
  });

  VerifyEmailState copyWith({
    bool? loader,
    String? emailError,
  }) {
    return VerifyEmailState(
      loader: loader ?? this.loader,
      emailError: emailError ?? this.emailError,
    );
  }

  @override
  List<Object> get props => [
    loader,
    emailError,
  ];
}
