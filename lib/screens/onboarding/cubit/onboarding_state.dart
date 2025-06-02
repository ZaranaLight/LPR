part of 'onboarding_cubit.dart';

class OnboardingState extends Equatable {
  final int currentPage;

  final List<OnboardingModel> onboardingPages;

  static final List<OnboardingModel> defaultPages = [
    OnboardingModel(
      image: AssetRes.onboardingImg,
      title: navigatorKey.currentState?.context.l10n?.seamlessRides ?? "",

      description:
          navigatorKey.currentState?.context.l10n?.smartPickupsSaferDropOffs ??
          "",
    ),
    OnboardingModel(
      image: AssetRes.artworkImg,
      title: navigatorKey.currentState?.context.l10n?.enableYourLocation ?? "",
      description:
          navigatorKey
              .currentState
              ?.context
              .l10n
              ?.allowLocationAccessToEnsure ??
          "",
    ),
  ];

  const OnboardingState({this.currentPage = 0, required this.onboardingPages});

  OnboardingState copyWith({
    int? currentPage,
    List<OnboardingModel>? onboardingPages,
  }) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      onboardingPages: onboardingPages ?? this.onboardingPages,
    );
  }

  @override
  List<Object?> get props => [currentPage, onboardingPages];
}
