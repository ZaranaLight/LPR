import 'package:lpr_driver/lpr_driver.dart';

class ErrorText extends StatelessWidget {
  const ErrorText({super.key, this.error, this.topPadding = 0});

  final String? error;
  final double topPadding;

  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(
      firstChild: Padding(
        padding: EdgeInsets.only(top: topPadding, left: 10.pw),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Error Icon
            Padding(
              padding: EdgeInsets.only(top: 1),
              child: SvgAsset(
                imagePath: AssetRes.errorIcon,
                height: Constants.isTablet ? 9.pw : 16.pw,
              ),
            ),

            /// Space
            ///
            SizedBox(width: 4.pw),

            Expanded(
              child: Text(
                error.toString(),
                style: styleW400S12.copyWith(color: ColorRes.red),
                maxLines: 2,
              ),
            ),
          ],
        ),
      ),
      secondChild: 100.w.spaceHorizontal,
      alignment: Alignment.center,
      sizeCurve: Curves.bounceOut,
      firstCurve: Curves.bounceOut,
      secondCurve: Curves.bounceOut,
      crossFadeState: (error ?? '').isNotEmpty
          ? CrossFadeState.showFirst
          : CrossFadeState.showSecond,
      duration: 300.milliseconds,
    );
  }
}

// CheckBoxBtn Widget
class CheckBoxBtn extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChange;
  final String? text;

  const CheckBoxBtn({super.key, required this.value, this.onChange, this.text});

  @override
  Widget build(BuildContext context) {
    final checkbox = AnimatedSwitcher(
      duration: 300.milliseconds,
      transitionBuilder: (Widget child, Animation<double> animation) {
        return ScaleTransition(
          scale: Tween<double>(begin: 0.8, end: 1).animate(animation),
          child: child,
        );
      },
      child: Builder(
        key: ValueKey<bool>(value),
        builder: (con) {
          if (value) {
            return Container(
              height: 16.pw,
              width: 16.pw,
              decoration: BoxDecoration(
                color: ColorRes.primary,
                borderRadius: BorderRadius.circular(4.pw),
              ),
              alignment: Alignment.center,
              child: SvgAsset(
                imagePath: AssetRes.tickRightIcon,
                color: ColorRes.white,
                height: 5.pw,
              ),
            );
          }
          return Container(
            height: 16.pw,
            width: 16.pw,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.pw),
              border: Border.all(
                color: ColorRes.greyShade1.withValues(alpha: 0.1),
              ),
            ),
          );
        },
      ),
    );

    /// If no text provided, return just the checkbox
    if (text == null) return checkbox;

    /// Return checkbox and text in a row
    return InkWell(
      onTap: () {
        /// Toggle the value and pass it back
        if (onChange != null) {
          onChange!(!value);
        }
      },
      borderRadius: BorderRadius.circular(4.pw),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ///CheckBOx Ion
          checkbox,

          ///Space
          10.ph.spaceHorizontal,

          ///Text
          Padding(
            padding: EdgeInsets.only(right: 15.pw),
            child: Text(text!, style: styleW400S14),
          ),
        ],
      ),
    );
  }
}

class EmptyDataBox extends StatelessWidget {
  const EmptyDataBox({super.key, this.text});

  final String? text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100.ph,
      child: Center(child: Text(text ?? "No Data Found!")),
    );
  }
}

class AppRefreshIndicator extends StatelessWidget {
  final Widget child;
  final Future<void> Function()? onRefresh;

  const AppRefreshIndicator({
    super.key,
    required this.child,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    if (onRefresh == null) return child;
    return RefreshIndicator(
      onRefresh: onRefresh!,
      backgroundColor: ColorRes.white,
      color: ColorRes.primary,
      child: child,
    );
  }
}

class RadioButtonCell extends StatelessWidget {
  const RadioButtonCell({
    super.key,
    this.title = "",
    this.isSelected = false,
    this.onTap,
  });

  final String title;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(5),
        child: Padding(
          padding: EdgeInsets.only(top: 5.ph, bottom: 5.ph, right: 10.pw),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 4),
                child: AnimatedSwitcher(
                  duration: 300.milliseconds,
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                        return ScaleTransition(scale: animation, child: child);
                      },
                  child: Builder(
                    key: ValueKey<bool>(isSelected),
                    builder: (context) {
                      if (isSelected) {
                        return Container(
                          height: 15,
                          width: 15,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: ColorRes.primary,
                              width: 5,
                            ),
                          ),
                        );
                      } else {
                        return Container(
                          height: 15,
                          width: 15,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: ColorRes.primary,
                              width: 1,
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ),

              /// Space
              10.pw.spaceHorizontal,

              Text(title, style: styleW400S16),
            ],
          ),
        ),
      ),
    );
  }
}

class RadioButtonCell2 extends StatelessWidget {
  const RadioButtonCell2({
    super.key,
    this.title = "",
    this.isSelected = false,
    this.onTap,
  });

  final String title;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(5),
        child: Padding(
          padding: EdgeInsets.only(top: 5.ph, bottom: 5.ph),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 4),
                child: AnimatedSwitcher(
                  duration: 300.milliseconds,
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                        return ScaleTransition(scale: animation, child: child);
                      },
                  child: Container(
                    key: ValueKey<bool>(isSelected),
                    height: 16,
                    width: 16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected
                            ? ColorRes.primary
                            : ColorRes.greyShade1.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Center(
                      child: Builder(
                        builder: (context) {
                          if (isSelected) {
                            return Container(
                              height: 8.28,
                              width: 8.28,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: ColorRes.primary,
                              ),
                            );
                          } else {
                            return SizedBox();
                          }
                        },
                      ),
                    ),
                  ),
                ),
              ),

              /// Space
              10.pw.spaceHorizontal,

              Text(title, style: styleW400S14),
            ],
          ),
        ),
      ),
    );
  }
}

class AppIconButton extends StatelessWidget {
  const AppIconButton({super.key, required this.icon, this.onTap});

  final String icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.pw,
      width: 40.pw,
      decoration: BoxDecoration(
        color: ColorRes.greyShade4,
        shape: BoxShape.circle,
        border: Border.all(color: ColorRes.greyShade4),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(500),
          child: Center(
            child: SvgAsset(imagePath: icon, height: 20.pw),
          ),
        ),
      ),
    );
  }
}
