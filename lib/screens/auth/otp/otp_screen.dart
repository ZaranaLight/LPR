import 'package:lpr_driver/common/widget/appbars.dart';
import 'package:lpr_driver/common/widget/buttons.dart';
import 'package:lpr_driver/common/widget/common_widgets.dart';
import 'package:lpr_driver/common/widget/custom_scroll.dart';
import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/auth/otp/cubit/otp_cubit.dart';
import 'package:pinput/pinput.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  static const routeName = "otp";

  static Widget builder(BuildContext context) {
    return BlocProvider<OtpCubit>(
      create: (c) => OtpCubit(),
      child: OtpScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OtpCubit, OtpState>(
      builder: (context, state) {
        return Scaffold(
          body: Column(
            children: [
              /// Appbar
              CommonAppbar(),

              /// verification content
              Expanded(
                child: StackedLoader(
                  loading: state.loader,
                  child: CustomSingleChildScroll(
                    padding: EdgeInsets.only(
                      left: Constants.horizontalPadding,
                      right: Constants.horizontalPadding,
                      bottom:
                          Constants.safeAreaPadding.bottom +
                          Constants.horizontalPadding,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Space
                        8.ph.spaceVertical,

                        /// Title
                        Text(
                          context.l10n?.verification ?? "",
                          style: styleW700S24.copyWith(
                            color: ColorRes.black4,
                            height: 0,
                          ),
                        ),

                        /// Space
                        8.ph.spaceVertical,

                        /// Title
                        Text(
                          context.l10n?.enterTheVerificationCode ?? "",
                          style: styleW400S16.copyWith(
                            color: ColorRes.gray,
                            height: 0,
                          ),
                        ),

                        /// Space
                        24.ph.spaceVertical,

                        /// OTP Input
                        Pinput(
                          length: 6,
                          onCompleted: (str) =>
                              context.read<OtpCubit>().onVerifyTap(context),
                          onSubmitted: (str) =>
                              context.read<OtpCubit>().onVerifyTap(context),
                          errorText: state.otpError,
                          onChanged: context.read<OtpCubit>().onOtpChanged,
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
                        11.ph.spaceVertical,

                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              context.read<OtpCubit>().onVerifyTap(context);
                            },
                            borderRadius: BorderRadius.circular(5),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 5.ph,
                                horizontal: 5.pw,
                              ),
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text:
                                          context.l10n?.ifYouDidNotReceiveCode,
                                      style: styleW400S16.copyWith(
                                        color: ColorRes.gray,
                                      ),
                                    ),
                                    TextSpan(
                                      text: " ${context.l10n?.resendCode}",
                                      style: styleW400S16.copyWith(
                                        color: ColorRes.primary2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        /// Space
                        56.ph.spaceVertical,

                        /// Submit Button
                        SubmitButton(
                          title: context.l10n?.verify ?? "",
                          onTap: () {
                            context.read<OtpCubit>().onVerifyTap(context);
                          },
                        ),
                      ],
                    ),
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
      width: 48.pw,
      height: 48.pw,
      textStyle: styleW400S16,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6.pw),
        color: ColorRes.white,
        border: Border.all(color: ColorRes.lightGray2),
      ),
    );
  }
}
