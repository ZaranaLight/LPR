import 'package:lpr_driver/lpr_driver.dart';

class BottomButtonWidget extends StatelessWidget {
  final bool isScheduleScreen;

  const BottomButtonWidget({super.key, this.isScheduleScreen = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: Constants.horizontalPadding,
        right: Constants.horizontalPadding,
        bottom: Constants.safeAreaPadding.bottom + 20.pw,
        top: 10.pw,
      ),
      child: isScheduleScreen
          ? Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Constants.isTablet ? 30.pw : 0,
              ),
              child: EmptyButton(
                onTap: () {
                  context.navigator.pop();
                },
                isShowBorder: true,
                height: 48.pw,
                title: context.l10n?.back ?? "",
              ),
            )
          : Row(
              children: [
                Expanded(
                  child: EmptyButton(
                    onTap: () {
                      context.navigator.pop();
                    },
                    isShowBorder: true,
                    height: 48.pw,
                    title: context.l10n?.back ?? "",
                  ),
                ),

                ///Space
                20.pw.spaceHorizontal,

                /// Submit Button
                Expanded(
                  child: SubmitButton(
                    height: 48.pw,
                    onTap: () {
                      context.navigator.pushReplacementNamed(TripTrackingScreen.routeName);
                    },
                    title: context.l10n?.startTip ?? "",
                  ),
                ),
              ],
            ),
    );
  }
}
