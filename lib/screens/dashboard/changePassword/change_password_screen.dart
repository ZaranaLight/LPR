import 'package:lpr_driver/lpr_driver.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  static const routeName = "change_password_screen";

  static Widget builder(BuildContext context) {
    return BlocProvider<ChangePasswordCubit>(
      create: (c) => ChangePasswordCubit(),
      child: ChangePasswordScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
      builder: (context, state) {
        return Scaffold(
          body: Column(
            children: [
              /// Space
              5.ph.spaceVertical,

              /// Appbar
              CommonAppbar(title: context.l10n?.changePassword ?? ""),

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
                        10.ph.spaceVertical,

                        ///New Password
                        AppTextField(
                          controller: state.newPasswordController,
                          header: context.l10n?.enterNewPassword,
                          hintText: context.l10n?.enterNewPassword,
                          error: state.newPwdError,
                          textInputType: TextInputType.visiblePassword,
                          obscureText: state.hidePwd,
                          suffixIcon: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(5),
                              onTap: context
                                  .read<ChangePasswordCubit>()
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
                                    height: 20.pw,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        /// Space
                        17.ph.spaceVertical,

                        /// Confirm Password Field
                        AppTextField(
                          controller: state.confirmPasswordController,
                          header: context.l10n?.enterConfirmPassword,
                          hintText: context.l10n?.enterConfirmPassword,
                          error: state.confirmPwdError,
                          textInputType: TextInputType.visiblePassword,
                          obscureText: state.hideConPwd,
                          suffixIcon: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(5),
                              onTap: context
                                  .read<ChangePasswordCubit>()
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
                                    width: 20.pw,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        /// Space
                        32.ph.spaceVertical,

                        /// Submit Button
                        SubmitButton(
                          title: context.l10n?.change ?? "",
                          onTap: () {
                            context.read<ChangePasswordCubit>().onChangeTap(
                              context,
                            );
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
