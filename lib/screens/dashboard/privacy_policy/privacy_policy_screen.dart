import 'package:lpr_driver/lpr_driver.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  static const routeName = "privacy_policy";

  static Widget builder(BuildContext context) {
    return BlocProvider<PrivacyPolicyCubit>(
      create: (c) => PrivacyPolicyCubit(),
      child: PrivacyPolicyScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PrivacyPolicyCubit, PrivacyPolicyState>(
      builder: (context, state) {
        return Scaffold(
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Appbar
              Container(
                decoration: BoxDecoration(
                  color: ColorRes.white,
                  border: Border(
                    bottom: BorderSide(color: ColorRes.borderColor, width: 2.0),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: ColorRes.black.withValues(alpha: 0.05),
                      // Color with opacity
                      offset: Offset(0, 1),
                      // x = 0, y = 4
                      blurRadius: 2,
                      // blur = 10
                      spreadRadius: 0, // spread = 0
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonAppbar(
                      title: context.l10n?.privacyPolicy ?? "",
                      showBackBtn: true,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: Constants.horizontalPadding,
                      ),
                      child: Text(
                        'Last updated on ${DateTime.now().toDdMmYyyy}',
                        style: styleW400S16.copyWith(color: ColorRes.gray),
                      ),
                    ),

                    ///Space
                    16.ph.spaceVertical,
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.only(
                  left: Constants.horizontalPadding + 5.pw,
                  right: Constants.horizontalPadding + 5.pw,
                  bottom:
                      Constants.safeAreaPadding.bottom +
                      Constants.horizontalPadding,
                  top: Constants.horizontalPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Title
                    Text(
                      'Introduction',
                      style: styleW600S20.copyWith(color: ColorRes.black2),
                    ),

                    /// Space
                    9.ph.spaceVertical,

                    /// Description
                    Text(
                      'This Privacy Policy explains how we collect, use, and protect your personal information when you use our service. Please read this policy carefully to understand our practices regarding your personal data.',
                      style: styleW400S16.copyWith(color: ColorRes.gray),
                    ),

                    /// Space
                    Constants.horizontalPadding.spaceVertical,

                    /// Title
                    Text(
                      'Data Collection',
                      style: styleW600S20.copyWith(color: ColorRes.black2),
                    ),

                    /// Space
                    9.ph.spaceVertical,

                    /// Description
                    Text(
                      'This Privacy Policy explains how we collect, use, and protect your personal information when you use our service. Please read this policy carefully to understand our practices regarding your personal data.',
                      style: styleW400S16.copyWith(color: ColorRes.gray),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
