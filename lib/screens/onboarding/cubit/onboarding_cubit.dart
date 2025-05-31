import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/auth/login/login_screen.dart';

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

  void goToNextPage(BuildContext context) {
    final nextPage = state.currentPage + 1;
    if (nextPage < state.onboardingPages.length) {
      pageController?.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      changePage(nextPage);
    } else {
      context.navigator.pushNamed(
        LoginScreen.routeName,
      ); // Navigate to the next screen
    }
  }

  @override
  Future<void> close() {
    pageController?.dispose(); // Clean up the controller
    return super.close();
  }
}
