import 'dart:ui';

import 'package:lpr_driver/lpr_driver.dart';

void openAppDialog(
  BuildContext context, {
    String? title,
    String? description,
    String? submitText,
    VoidCallback? submitAction,
    String? cancelText,
    VoidCallback? cancelAction,
  }) {
  showDialog(
    context: context,
    builder: (context) {
      return AppDialog(
        title: title,
        description: description,
        submitText: submitText,
        submitAction: submitAction,
        cancelText: cancelText,
        cancelAction: cancelAction,
      );
    },
    barrierDismissible: false,
    barrierColor: ColorRes.black.withValues(alpha: 0.45),
  );
}

class AppDialog extends StatelessWidget {
  const AppDialog({super.key, this.title, this.description, this.submitText, this.submitAction, this.cancelText, this.cancelAction});

  final String? title;
  final String? description;
  final String? submitText;
  final VoidCallback? submitAction;
  final String? cancelText;
  final VoidCallback? cancelAction;

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 42.pw),
          child: Material(
            color: ColorRes.white,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: EdgeInsets.all(24.ph),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title ?? '',
                    style: styleW500S24.copyWith(color: ColorRes.black2),
                    textAlign: TextAlign.center,
                  ),

                  /// Space
                  24.ph.spaceVertical,

                  Text(
                    description ?? '',
                    style: styleW400S16.copyWith(color: ColorRes.black2),
                    textAlign: TextAlign.start,
                  ),

                  /// Space
                  4.ph.spaceVertical,

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: cancelAction ?? () => Navigator.of(context).pop(),
                        child: Text(
                          cancelText!,
                          style: styleW500S16.copyWith(color: ColorRes.primary2),
                        ),
                      ),
                      TextButton(
                        onPressed: submitAction,
                        child: Text(
                          submitText!,
                          style: styleW500S16.copyWith(color: ColorRes.primary2),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
