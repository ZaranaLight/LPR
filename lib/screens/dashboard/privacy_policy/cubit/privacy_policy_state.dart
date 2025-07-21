part of 'privacy_policy_cubit.dart';

class PrivacyPolicyState extends Equatable {
  const PrivacyPolicyState({
    this.loader = false,
    this.privacyPolicyText = "",
  });

  final bool loader;
  final String privacyPolicyText;

  PrivacyPolicyState copyWith({
    bool? loader,
    String? privacyPolicyText,
  }) {
    return PrivacyPolicyState(
      loader: loader ?? this.loader,
      privacyPolicyText: privacyPolicyText ?? this.privacyPolicyText,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    privacyPolicyText,
  ];
}
