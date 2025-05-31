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
          appBar: AppBar(
            leading: IconButton(
              onPressed: () {},
              icon: SvgAsset(imagePath: AssetRes.arrowLeftIcon),
            ),
          ),
          body: StackedLoader(
            loading: state.loader,

            child: CustomSingleChildScroll(
              padding: EdgeInsets.symmetric(
                horizontal: Constants.horizontalPadding,
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  /// Space
                  70.ph.spaceVertical,

                  /// Title
                  Text(
                    context.l10n?.welcomeBack ?? "",
                    style: styleW700S24.copyWith(
                      color: ColorRes.black4,
                      height: 0,
                    ),
                  ),

                  /// Space
                  8.ph.spaceVertical,

                  /// Title
                  Text(
                    context.l10n?.pleaseSignInYourAccountToStart ?? "",
                    style: styleW400S16.copyWith(
                      color: ColorRes.gray,
                      height: 0,
                    ),
                  ),

                  /// Space
                  24.ph.spaceVertical,

                  Pinput(
                    length: 6,
                    onCompleted: (str) =>
                        context.read<OtpCubit>().onVerifyTap(context),
                    onSubmitted: (str) =>
                        context.read<OtpCubit>().onVerifyTap(context),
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
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  PinTheme pinTheme() {
    return PinTheme(
      width: 55.pw,
      height: 55.pw,
      textStyle: styleW400S16,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: ColorRes.greyShade4,
        border: Border.all(color: ColorRes.greyShade1.withValues(alpha: 0.06)),
      ),
    );
  }
}
