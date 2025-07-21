part of 'terms_of_use_cubit.dart';

class TermsOfUseState extends Equatable {
  const TermsOfUseState({
    this.loader = false,
    this.termsOfUseText = "",
  });

  final bool loader;
  final String termsOfUseText;

  TermsOfUseState copyWith({
    bool? loader,
    String? termsOfUseText,
  }) {
    return TermsOfUseState(
      loader: loader ?? this.loader,
      termsOfUseText: termsOfUseText ?? this.termsOfUseText,
    );
  }

  @override
  List<Object?> get props => [
    loader,
    termsOfUseText,
  ];
}
