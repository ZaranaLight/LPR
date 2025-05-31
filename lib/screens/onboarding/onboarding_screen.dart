import 'package:lpr_driver/common/widget/buttons.dart';
import 'package:lpr_driver/lpr_driver.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const routeName = "onboarding";

  static Widget builder(BuildContext context) {
    return BlocProvider<OnboardingCubit>(
      create: (c) => OnboardingCubit(context),
      child: OnboardingScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          final cubit = context.read<OnboardingCubit>();
          return Column(
            children: [
              ///Page Indicator
              Expanded(
                child: PageView.builder(
                  controller: cubit.pageController,
                  itemCount: state.onboardingPages.length,
                  onPageChanged: cubit.changePage,
                  itemBuilder: (context, index) =>
                      OnboardingPageWidget(model: state.onboardingPages[index]),
                ),
              ),

              ///Get Started Button
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 28.pw,
                  vertical: 20.pw,
                ),
                child: SubmitButton(
                  title: state.currentPage == state.onboardingPages.length - 1
                      ? context.l10n?.useMyLocation
                      : context.l10n?.getStarted ?? "",
                  onTap: () {
                    cubit.goToNextPage(context);
                  },
                ),
              ),

              /// Space
              20.pw.spaceVertical,
            ],
          );
        },
      ),
    );
  }
}
