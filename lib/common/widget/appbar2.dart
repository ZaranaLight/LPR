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
      padding: EdgeInsets.only(right: 18.pw, left: 24.pw, top: 10.ph),
      decoration: BoxDecoration(
        color: ColorRes.white,
        border: Border.all(color: ColorRes.borderColor),
        boxShadow: [
          BoxShadow(
            color: ColorRes.black.withOpacity(0.05),
            offset: Offset(0, 1),
            blurRadius: 2,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        children: [
          /// Space
          45.pw.spaceVertical,

          /// App Bar Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title ?? "",
                style: styleW700S24.copyWith(color: ColorRes.black2),
              ),
              if (onNotificationTap != null)
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onNotificationTap,
                    borderRadius: BorderRadius.circular(5.pw),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.pw,
                        vertical: 4.pw,
                      ),
                      child: Stack(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 0.pw),
                            child: SvgAsset(
                              imagePath: AssetRes.notificationIcon,
                              width: 24.pw,
                              height: 24.pw,
                            ),
                          ),

                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              width: 14.pw,
                              height: 14.pw,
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
                                  style: styleW500S12.copyWith(
                                    fontSize: 10,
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
