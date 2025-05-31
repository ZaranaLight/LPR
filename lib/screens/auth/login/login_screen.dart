import 'package:lpr_driver/common/widget/app_text_feild.dart';
import 'package:lpr_driver/common/widget/buttons.dart';
import 'package:lpr_driver/common/widget/custom_scroll.dart';
import 'package:lpr_driver/lpr_driver.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  static const routeName = "login";

  static Widget builder(BuildContext context) {
    return BlocProvider<LoginCubit>(
      create: (c) => LoginCubit(),
      child: LoginScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<LoginCubit, LoginState>(
        builder: (context, state) {
          return StackedLoader(
            loading: state.loader,
            child: CustomSingleChildScroll(
              padding: EdgeInsets.only(
                left: Constants.horizontalPadding,
                right: Constants.horizontalPadding,
                top: Constants.horizontalPadding,
                bottom:
                Constants.safeAreaPadding.bottom +
                    Constants.horizontalPadding,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,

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

                  /// Email
                  AppTextField(
                    controller: state.userIdController,
                    hintText: context.l10n?.enterUserId,
                    error: state.userIdError,
                    header: context.l10n?.userId,
                    textInputType: TextInputType.text,
                  ),

                  /// Space
                  24.ph.spaceVertical,

                  /// Password
                  AppTextField(
                    controller: state.passwordController,
                    hintText: context.l10n?.enterYourPassword,
                    error: state.pwdError,
                    header: context.l10n?.password ?? "",
                    textInputType: TextInputType.visiblePassword,
                    obscureText: state.hidePwd,
                    suffixIcon: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(5),
                        onTap: context
                            .read<LoginCubit>()
                            .onPwdVisibilityChanged,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          child: AnimatedSwitcher(
                            duration: 300.milliseconds,
                            transitionBuilder:
                                (Widget child, Animation<double> animation) {
                                  return ScaleTransition(
                                    scale: animation,
                                    child: child,
                                  );
                                },
                            child: SvgAsset(
                              key: ValueKey<bool>(state.hidePwd),
                              imagePath: state.hidePwd
                                  ? AssetRes.eyeSlashIcon
                                  : AssetRes.eyeOpenIcon,
                              height: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  /// Space
                  26.ph.spaceVertical,

                  SizedBox(
                    width: 100.w,
                    child: Wrap(
                      alignment: WrapAlignment.end,

                      children: [
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              // context.navigator.pushNamed(
                              //   ForgotPwdScreen.routeName,
                              // );
                            },
                            borderRadius: BorderRadius.circular(5),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 5.ph,
                                horizontal: 10.pw,
                              ),
                              child: Text(
                                context.l10n?.forgotPassword ?? "",
                                style: styleW500S12.copyWith(
                                  color: ColorRes.primary2,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// Space
                  29.ph.spaceVertical,

                  SubmitButton(
                    title: context.l10n?.login,
                    onTap: () => {
                      context.read<LoginCubit>().onTapLoginTap(context),
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
