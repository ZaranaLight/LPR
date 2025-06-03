part of 'terms_of_use_cubit.dart';

class TermsOfUseState extends Equatable {
  const TermsOfUseState({this.loader = false});

  final bool loader;

  TermsOfUseState copyWith({bool? loader, int? selectedIndex}) {
    return TermsOfUseState(loader: loader ?? this.loader);
  }

  @override
  List<Object?> get props => [loader];
}
