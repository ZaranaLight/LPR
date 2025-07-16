import 'package:lpr_driver/lpr_driver.dart';

class OtpVerifyScreen extends StatelessWidget {
  const OtpVerifyScreen({super.key});

  static const routeName = "otp_verify_screen";

  static Widget builder(BuildContext context) {
    final userEmail = context.args is String ? context.args as String : null;

    return BlocProvider<VerifyOtpCubit>(
      create: (c) => VerifyOtpCubit(userEmail),
      child: OtpVerifyScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerifyOtpCubit, VerifyOtpState>(
      builder: (context, state) {
        return Scaffold(
          body: Column(
            children: [
              /// Space
              5.ph.spaceVertical,

              /// Appbar
              CommonAppbar(title: context.l10n?.verifyOTP ?? ""),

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

                      /// OTP Input
                      Pinput(
                        length: 6,
                        controller: context.read<VerifyOtpCubit>().otpController,
                        onCompleted: (str) => context.read<VerifyOtpCubit>().onTapVerifyOTP(context),
                        onSubmitted: (str) => context.read<VerifyOtpCubit>().onTapVerifyOTP(context),
                        autofocus: true,
                        defaultPinTheme: pinTheme(),
                        disabledPinTheme: pinTheme(),
                        focusedPinTheme: pinTheme().copyWith(
                          decoration: pinTheme().decoration?.copyWith(
                            border: Border.all(color: ColorRes.primary),
                          ),
                        ),
                        submittedPinTheme: pinTheme().copyWith(
                          decoration: pinTheme().decoration?.copyWith(
                            border: Border.all(color: ColorRes.primary),
                          ),
                        ),
                        errorPinTheme: pinTheme().copyWith(
                          decoration: pinTheme().decoration?.copyWith(
                            border: Border.all(color: ColorRes.red),
                          ),
                        ),
                      ),

                      ///Error Text
                      ErrorText(error: state.otpError, topPadding: 4.ph),

                      /// Space
                      10.ph.spaceVertical,

                      /// Resend Code Text
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          /// Resend Code Text
                          Text(
                            context.l10n?.resendCodeIn ?? '',
                            style: styleW400S16.copyWith(
                              color: ColorRes.gray,
                            ),
                          ),

                          2.pw.spaceHorizontal,

                          /// Resend OTP Button and Timer
                          BlocSelector<VerifyOtpCubit, VerifyOtpState, Duration>(
                            selector: (state) => state.resendTimerDuration,
                            builder: (context, state) {
                              if (state.inSeconds == 0) {
                                return InkWell(
                                  borderRadius: BorderRadius.circular(5.pw),
                                  onTap: () => context.read<VerifyOtpCubit>().resendOTP(context),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 2.pw),
                                    child: Text(
                                      context.l10n?.resend ?? '',
                                      style: styleW400S16.copyWith(
                                        color: ColorRes.primary2,
                                      ),
                                    ),
                                  ),
                                );
                              }

                              return Text(
                                state.formatDuration(),
                                style: styleW400S16.copyWith(
                                  color: ColorRes.primary2,
                                ),
                              );
                            },
                          ),
                        ],
                      ),

                      /// Space
                      32.ph.spaceVertical,

                      /// Submit Button
                      SubmitButton(
                        loading: state.loader,
                        title: context.l10n?.verify ?? "",
                        onTap: () {
                          context.read<VerifyOtpCubit>().onTapVerifyOTP(context);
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

  PinTheme pinTheme() {
    return PinTheme(
      width: Constants.isTablet ? 35.pw : 48.pw,
      height: Constants.isTablet ? 30.pw : 48.pw,
      textStyle: styleW400S16,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6.pw),
        color: ColorRes.white,
        border: Border.all(color: ColorRes.lightGray2),
      ),
    );
  }
}
