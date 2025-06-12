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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).unfocus();
    });
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          final cubit = context.read<OnboardingCubit>();
          return Column(
            children: [

              ///Page Indicator
              Flexible(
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
                padding: EdgeInsets.only(
                  left: 28.pw,
                  right: 28.pw,
                  top: 0.pw,
                  bottom: Constants.safeAreaPadding.bottom + 20.pw,
                ),
                child: SubmitButton(
                  title: state.currentPage == state.onboardingPages.length - 1
                      ? context.l10n?.useMyLocation
                      : context.l10n?.getStarted ?? "",
                  onTap: () {
                    context.read<OnboardingCubit>().goToNextPage(context);
                  },
                ),
              ),



              /// Space
              80.ph.spaceVertical,
            ],
          );
        },
      ),
    );
  }
}
