import 'package:lpr_driver/common/widget/app_text_feild.dart';
import 'package:lpr_driver/common/widget/appbars.dart';
import 'package:lpr_driver/common/widget/buttons.dart';
import 'package:lpr_driver/common/widget/custom_scroll.dart';
import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/auth/recover_key/cubit/recover_key_cubit.dart';

class RecoverKeyScreen extends StatelessWidget {
  const RecoverKeyScreen({super.key});

  static const routeName = "recover_key";

  static Widget builder(BuildContext context) {
    return BlocProvider<RecoverKeyCubit>(
      create: (c) => RecoverKeyCubit(),
      child: RecoverKeyScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecoverKeyCubit, RecoverKeyState>(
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
                          context.l10n?.recoverKey ?? "",
                          style: styleW700S24.copyWith(
                            color: ColorRes.black4,
                            height: 0,
                          ),
                        ),

                        /// Space
                        8.ph.spaceVertical,

                        /// Enter Email Text
                        Text(
                          context
                                  .l10n
                                  ?.enterYourEmailAddressToSetPasswordAgain ??
                              "",
                          style: styleW400S16.copyWith(
                            color: ColorRes.gray,
                            height: 0,
                          ),
                        ),

                        /// Space
                        24.ph.spaceVertical,

                        AppTextField(
                          controller: state.userIdController,
                          header: context.l10n?.userId,
                          hintText: context.l10n?.enterUserId,
                          error: state.userIdError,
                        ),

                        /// Space
                        56.pw.spaceVertical,

                        /// Submit Button
                        SubmitButton(
                          title: context.l10n?.continueCap ?? "",
                          onTap: () {
                            context.read<RecoverKeyCubit>().onContinueTap(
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
