import 'package:lpr_driver/common/widget/app_text_feild.dart';
import 'package:lpr_driver/common/widget/appbars.dart';
import 'package:lpr_driver/common/widget/buttons.dart';
import 'package:lpr_driver/common/widget/custom_scroll.dart';
import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/auth/new_password/cubit/new_password_cubit.dart';

class NewPasswordScreen extends StatelessWidget {
  const NewPasswordScreen({super.key});

  static const routeName = "new_password";

  static Widget builder(BuildContext context) {
    return BlocProvider<NewPasswordCubit>(
      create: (c) => NewPasswordCubit(),
      child: NewPasswordScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewPasswordCubit, NewPasswordState>(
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

                        /// Recover Key Title
                        Text(
                          context.l10n?.newPassword ?? "",
                          style: styleW700S24.copyWith(
                            color: ColorRes.black4,
                            height: 0,
                          ),
                        ),

                        /// Space
                        24.ph.spaceVertical,

                        AppTextField(
                          controller: state.newPasswordController,
                          header: context.l10n?.newPassword,
                          hintText: context.l10n?.enterNewPassword,
                          error: state.newPwdError,
                          textInputType: TextInputType.visiblePassword,
                          obscureText: state.hidePwd,
                          suffixIcon: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(5),
                              onTap: context
                                  .read<NewPasswordCubit>()
                                  .onPwdVisibilityChanged,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                child: AnimatedSwitcher(
                                  duration: 300.milliseconds,
                                  transitionBuilder:
                                      (
                                        Widget child,
                                        Animation<double> animation,
                                      ) {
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
                        16.ph.spaceVertical,

                        /// Confirm Password Field
                        AppTextField(
                          controller: state.confirmPasswordController,
                          header: context.l10n?.confirmPasswordIsRequired,
                          hintText: context.l10n?.enterConfirmPassword,
                          error: state.confirmPwdError,
                          textInputType: TextInputType.visiblePassword,
                          obscureText: state.hideConPwd,
                          suffixIcon: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(5),
                              onTap: context
                                  .read<NewPasswordCubit>()
                                  .onConPwdVisibilityChanged,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                child: AnimatedSwitcher(
                                  duration: 300.milliseconds,
                                  transitionBuilder:
                                      (
                                        Widget child,
                                        Animation<double> animation,
                                      ) {
                                        return ScaleTransition(
                                          scale: animation,
                                          child: child,
                                        );
                                      },
                                  child: SvgAsset(
                                    key: ValueKey<bool>(state.hideConPwd),
                                    imagePath: state.hideConPwd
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
                        56.pw.spaceVertical,

                        /// Submit Button
                        SubmitButton(
                          title: context.l10n?.save ?? "",
                          onTap: () {
                            context.read<NewPasswordCubit>().onSaveTap(context);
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
}
