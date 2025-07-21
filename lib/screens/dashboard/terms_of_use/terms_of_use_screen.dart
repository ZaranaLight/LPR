import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:lpr_driver/lpr_driver.dart';

class TermsOfUseScreen extends StatelessWidget {
  const TermsOfUseScreen({super.key});

  static const routeName = "terms_of_use";

  static Widget builder(BuildContext context) {
    return BlocProvider<TermsOfUseCubit>(
      create: (c) => TermsOfUseCubit(),
      child: TermsOfUseScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TermsOfUseCubit, TermsOfUseState>(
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
                child: CommonAppbar(title: context.l10n?.termsOfUse ?? ""),
              ),

              Expanded(
                child: StackedLoader(
                  loading: state.loader,
                  child: CustomSingleChildScroll(
                    emptyWidget: NoDataFoundScreen(),
                    onRefresh: context.read<TermsOfUseCubit>().fetchTermsOfUse,
                    showEmptyWidget: !state.loader && state.termsOfUseText.isEmpty,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: Constants.horizontalPadding,
                        right: Constants.horizontalPadding,
                        bottom: Constants.safeAreaPadding.bottom + Constants.horizontalPadding,
                        top: Constants.horizontalPadding,
                      ),
                      child: HtmlWidget(
                        state.termsOfUseText,
                      ),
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
