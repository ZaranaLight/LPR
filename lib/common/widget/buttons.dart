import 'package:lpr_driver/lpr_driver.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({
    super.key,
    this.title,
    this.onTap,
    this.enable = true,
    this.loading = false,
    this.style,
    this.height,
  });

  final String? title;
  final VoidCallback? onTap;
  final double? height;
  final TextStyle? style;
  final bool enable;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: 200.milliseconds,
      width: 100.w,
      alignment: Alignment.center,
      height: Constants.isTablet ? 48.ph : height ?? 48.ph,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.pw),
        color: enable
            ? ColorRes.primary2
            : ColorRes.primary2.withValues(alpha: 0.6),
      ),
      child: AnimatedSwitcher(
        duration: 300.milliseconds,
        transitionBuilder: (Widget child, Animation<double> animation) {
          return ScaleTransition(scale: animation, child: child);
        },
        child: Builder(
          key: ValueKey<bool>(loading),
          builder: (context) {
            if (loading) {
              return Center(
                child: SizedBox(
                  height: 25,
                  width: 25,
                  child: CircularProgressIndicator(color: ColorRes.white2),
                ),
              );
            }

            return Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: enable ? onTap : null,
                borderRadius: BorderRadius.circular(8.pw),

                child: Center(
                  child: Text(
                    title ?? '',
                    style:
                        style ??
                        styleW600S16.copyWith(
                          color: enable ? ColorRes.white2 : ColorRes.white2,
                        ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class EmptyButton extends StatelessWidget {
  const EmptyButton({
    super.key,
    this.title,
    this.onTap,
    this.height,
    this.width,
    this.enable = true,
    this.loading = false,
    this.isShowBorder = false,
  });

  final String? title;
  final double? height;
  final double? width;
  final VoidCallback? onTap;
  final bool enable;
  final bool loading;
  final bool isShowBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Constants.isTablet ? 45.ph : height ?? 48.ph,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.pw),
        border: Border.all(
          color: isShowBorder ? ColorRes.gray : Colors.transparent,
        ),
      ),
      child: AnimatedSwitcher(
        duration: 300.milliseconds,
        transitionBuilder: (Widget child, Animation<double> animation) {
          return ScaleTransition(scale: animation, child: child);
        },
        child: Builder(
          key: ValueKey<bool>(loading),
          builder: (context) {
            if (loading) {
              return Center(
                child: SizedBox(
                  height: 25,
                  width: 25,
                  child: CircularProgressIndicator(color: ColorRes.black),
                ),
              );
            }
            return Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: enable ? onTap : null,
                borderRadius: BorderRadius.circular(8.pw),
                child: Center(
                  child: Text(
                    title ?? '',
                    style: styleW600S16.copyWith(
                      color: enable ? ColorRes.gray : ColorRes.black2,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class ColorButton extends StatelessWidget {
  const ColorButton({
    super.key,
    this.title,
    this.prefixImg,
    this.onTap,
    this.enable = true,
    this.loading = false,
    this.isShowBorder = false,
    this.bgColor,
    this.height,
    this.textColor,
  });

  final String? title;
  final String? prefixImg;
  final VoidCallback? onTap;
  final bool enable;
  final bool loading;
  final bool isShowBorder;
  final Color? textColor;
  final Color? bgColor;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Constants.isTablet ? 45.ph : height ?? 48.ph,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.pw),
        color: bgColor,
        border: Border.all(
          color: isShowBorder ? ColorRes.primary2 : Colors.transparent,
        ),
      ),
      child: AnimatedSwitcher(
        duration: 300.milliseconds,
        transitionBuilder: (Widget child, Animation<double> animation) {
          return ScaleTransition(scale: animation, child: child);
        },
        child: Builder(
          key: ValueKey<bool>(loading),
          builder: (context) {
            if (loading) {
              return Center(
                child: SizedBox(
                  height: 25,
                  width: 25,
                  child: CircularProgressIndicator(color: ColorRes.black),
                ),
              );
            }
            return Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: enable ? onTap : null,
                borderRadius: BorderRadius.circular(8.pw),
                child: Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (prefixImg != null)
                        Padding(
                          padding: EdgeInsets.only(right: 8.0),
                          child: AssetsImg(
                            imagePath: prefixImg ?? "",
                            width:Constants.isTablet?10.pw: 16.pw,
                          ),
                        ),
                      Center(
                        child: Text(
                          title ?? '',
                          style: styleW500S16.copyWith(color: textColor),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
