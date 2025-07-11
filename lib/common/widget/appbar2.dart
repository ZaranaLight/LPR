import 'package:lpr_driver/lpr_driver.dart';

class AppBar2 extends StatelessWidget implements PreferredSizeWidget {
  const AppBar2({
    super.key,
    this.title,
    this.actions,
    this.leading,
    this.tabBarWidget,
    this.backgroundColor,
    this.onNotificationTap,
    this.elevation = 0.0,
  });

  final String? title;
  final List<Widget>? actions;
  final Widget? leading;
  final Widget? tabBarWidget;
  final Color? backgroundColor;
  final double elevation;
  final VoidCallback? onNotificationTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: Constants.safeAreaPadding.top + 5.ph),
      decoration: BoxDecoration(
        color: ColorRes.white,
        border: Border.all(color: ColorRes.borderColor),
        boxShadow: [
          BoxShadow(
            color: ColorRes.black.withValues(alpha: 0.05),
            offset: Offset(0, 1),
            blurRadius: 2,
            spreadRadius: 0,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// App Bar Row
          Padding(
            padding: EdgeInsets.only(
              right: onNotificationTap != null ? 15 : 18.pw,
              left: Constants.horizontalPadding,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 5.pw),
                  child: Text(
                    title ?? "",
                    style: styleW700S24.copyWith(color: ColorRes.black2),
                  ),
                ),
                if (onNotificationTap != null)
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onNotificationTap,
                      borderRadius: BorderRadius.circular(5.pw),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 5.pw,
                          vertical: 4.pw,
                        ),
                        child: Stack(
                          children: [
                            SvgAsset(
                              imagePath: AssetRes.notificationIcon,
                              width: Constants.isTablet
                                  ? 16.pw
                                  : Constants.horizontalPadding,
                              height: Constants.isTablet
                                  ? 16.pw
                                  : Constants.horizontalPadding,
                            ),

                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                width: Constants.isTablet ? 9.pw : 15.pw,
                                height: Constants.isTablet ? 9.pw : 15.pw,

                                decoration: BoxDecoration(
                                  color: ColorRes.red2,
                                  borderRadius: BorderRadius.circular(14.pw),
                                  border: Border.all(
                                    color: ColorRes.white,
                                    width: 1,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    '6',
                                    style: styleW500S10.copyWith(
                                      color: ColorRes.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          16.pw.spaceVertical,

          /// Tab Bar (passed as widget)
          tabBarWidget ?? SizedBox(),

          16.pw.spaceVertical,
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
