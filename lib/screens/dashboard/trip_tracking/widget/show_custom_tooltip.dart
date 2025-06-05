import 'package:lpr_driver/lpr_driver.dart';

void showCustomTooltip({
  required BuildContext context,
  required GlobalKey key,
  required Widget icon,
  required String message,
  Duration duration = const Duration(seconds: 3),
  BoxDecoration? decoration,
  TextStyle? textStyle,
  EdgeInsetsGeometry padding = const EdgeInsets.symmetric(
    horizontal: 12,
    vertical: 8,
  ),
  double verticalOffset = 70,
}) {
  final overlay = Overlay.of(context);
  final renderBox = key.currentContext?.findRenderObject() as RenderBox?;
  final overlayBox = overlay.context.findRenderObject() as RenderBox?;

  if (renderBox == null || overlayBox == null) return;

  final position = renderBox.localToGlobal(Offset.zero, ancestor: overlayBox);

  late OverlayEntry entry;

  entry = OverlayEntry(
    builder: (_) => Positioned(
      left: 24.pw,
      right: 24.pw,
      top: position.dy - verticalOffset,
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: padding,
          decoration:
              decoration ??
              BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Icon
              icon,

              /// Space
              12.pw.spaceHorizontal,

              /// Message
              Expanded(
                child: SizedBox(
                  width: MediaQuery.of(context).size.width - 120,
                  child: Text(
                    message,
                    maxLines: 5,
                    overflow: TextOverflow.ellipsis,
                    softWrap: true,
                    style: textStyle ?? TextStyle(color: ColorRes.red5),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  overlay.insert(entry);

  Future.delayed(duration, () {
    entry.remove();
  });
}
