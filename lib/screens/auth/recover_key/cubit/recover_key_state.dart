part of 'recover_key_cubit.dart';

class RecoverKeyState extends Equatable {
  final TextEditingController userIdController;
  final bool loader;
  final String userIdError;

  RecoverKeyState({
    this.loader = false,
    String? userIdText,
    this.userIdError = "",
  }) : userIdController = TextEditingController(text: userIdText);

  RecoverKeyState copyWith({
    String? userIdText,
    bool? loader,
    String? userIdError,
  }) {
    return RecoverKeyState(
      userIdText: userIdText ?? userIdController.text,
      loader: loader ?? this.loader,
      userIdError: userIdError ?? this.userIdError,
    );
  }

  @override
  List<Object> get props => [loader, userIdController.text, userIdError];
}
