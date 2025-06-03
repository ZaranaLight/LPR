part of 'privacy_policy_cubit.dart';

class PrivacyPolicyState extends Equatable {
  const PrivacyPolicyState({this.loader = false});

  final bool loader;

  PrivacyPolicyState copyWith({bool? loader, int? selectedIndex}) {
    return PrivacyPolicyState(loader: loader ?? this.loader);
  }

  @override
  List<Object?> get props => [loader];
}
