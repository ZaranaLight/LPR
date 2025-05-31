part of 'settings_cubit.dart';

class SettingsState extends Equatable {
  const SettingsState({this.loader = false});

  final bool loader;

  SettingsState copyWith({bool? loader}) {
    return SettingsState(loader: loader ?? this.loader);
  }

  @override
  List<Object> get props => [loader];
}
