import 'package:lpr_driver/lpr_driver.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key});

  static const routeName = "verify_email_screen";

  static Widget builder(BuildContext context) {
    return BlocProvider<VerifyEmailCubit>(
      create: (c) => VerifyEmailCubit(),
      child: VerifyEmailScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerifyEmailCubit, VerifyEmailState>(
      builder: (context, state) {
        return Scaffold(
          body: Column(
            children: [
              /// Space
              5.ph.spaceVertical,

              /// Appbar
              CommonAppbar(title: context.l10n?.verifyEmail ?? ""),

              /// verification content
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: Constants.horizontalPadding,
                    right: Constants.horizontalPadding,
                    bottom: Constants.safeAreaPadding.bottom + Constants.horizontalPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      /// Space
                      10.ph.spaceVertical,

                      /// Enter Email
                      AppTextField(
                        controller: context.read<VerifyEmailCubit>().emailController,
                        header: context.l10n?.enterEmailAddress,
                        hintText: context.l10n?.enterEmailAddress,
                        error: state.emailError,
                        textInputType: TextInputType.emailAddress,
                        suffixIcon: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          child: SvgAsset(
                            imagePath: AssetRes.emailIcon,
                            height: 20.pw,
                          ),
                        ),
                      ),

                      /// Space
                      17.ph.spaceVertical,

                      /// Space
                      32.ph.spaceVertical,

                      /// Submit Button
                      SubmitButton(
                        loading: state.loader,
                        title: context.l10n?.verify ?? "",
                        onTap: () {
                          context.read<VerifyEmailCubit>().onTapVerifyEmail(context);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
