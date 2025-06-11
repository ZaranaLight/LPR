import 'package:lpr_driver/lpr_driver.dart';

class CommonAppbar extends StatelessWidget {
  const CommonAppbar({
    super.key,
    this.title,
    this.actionWidgets = const [],
    this.showBackBtn = true,
    this.headerWidget,
  });

  final String? title;
  final Widget? headerWidget;
  final List<Widget> actionWidgets;
  final bool showBackBtn;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.only(
          left:   Constants.horizontalPadding - 5.pw,

          right: Constants.horizontalPadding,
          top: 0.pw,
          bottom: 8.ph,
        ),
        child: Row(
          children: [
            /// Back Button
            if (showBackBtn)
              Material(
                color: Colors.transparent,
                child: Padding(
                  padding: EdgeInsets.only(right: 5.pw),
                  child: InkWell(
                    onTap: context.navigator.pop,
                    borderRadius: BorderRadius.circular(5),
                    child: SizedBox(
                      height: Constants.isTablet?20.pw:40.pw,
                      width:Constants.isTablet?20.pw: 40.pw,
                      child: Center(
                        child: SvgAsset(
                          imagePath: AssetRes.arrowLeftIcon,


                        ),
                      ),
                    ),
                  ),
                ),
              )
            else
              8.pw.spaceHorizontal,

            /// Title
            headerWidget ??
                Expanded(
                  child: Text(
                    title ?? "",
                    style: styleW700S24.copyWith(
                      color: ColorRes.black4,
                      height: 0,
                    ),
                  ),
                ),

            /// Space
            10.ph.spaceHorizontal,

            /// Actions
            ...actionWidgets,
          ],
        ),
      ),
    );
  }
}
