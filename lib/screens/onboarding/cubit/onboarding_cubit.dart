import 'package:lpr_driver/lpr_driver.dart';

part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(BuildContext context)
    : super(
        OnboardingState(
          onboardingPages: [
            OnboardingModel(
              image: AssetRes.onboardingImg,
              title: context.l10n?.seamlessRides ?? "",
              description: context.l10n?.smartPickupsSaferDropOffs ?? "",
            ),
            OnboardingModel(
              image: AssetRes.artworkImg,
              title: context.l10n?.enableYourLocation ?? "",
              description: context.l10n?.allowLocationAccessToEnsure ?? "",
            ),
          ],
        ),
      );

  PageController? pageController = PageController();

  void refresh(OnboardingState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void changePage(int index) {
    refresh(state.copyWith(currentPage: index));
  }

  void goToNextPage(BuildContext context) async {
    await PrefService.set(PrefKeys.userData, false);
    final nextPage = state.currentPage + 1;
    if (nextPage < state.onboardingPages.length) {
      pageController?.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      changePage(nextPage);
    } else if(context.mounted){


      final hasPermission = await checkLocationPermission(context);
      navigatorKey.currentState?.context.navigator.pushNamedAndRemoveUntil(
        LoginScreen.routeName,
            (value) => false,
      );

      if (hasPermission) {
        await PrefService.set(PrefKeys.userData, true);
        navigatorKey.currentState?.context.navigator.pushNamedAndRemoveUntil(
          LoginScreen.routeName,
          (value) => false,
        );
      }
    }
  }

  @override
  Future<void> close() {
    pageController?.dispose(); // Clean up the controller
    return super.close();
  }
}
