import 'package:lpr_driver/lpr_driver.dart';

class BottomButtonWidget extends StatelessWidget {
  final bool isTripScreen;
  final bool? isTripInProgress;
  final VoidCallback onTap;

  const BottomButtonWidget({
    super.key,
    this.isTripScreen = false,
    this.isTripInProgress,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: Constants.horizontalPadding,
        right: Constants.horizontalPadding,
        bottom: Constants.safeAreaPadding.bottom + 20.pw,
        top: 10.pw,
      ),
      child: isTripScreen && (isTripInProgress ?? false) ? Row(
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
            child: BlocSelector<TripDetailCubit, TripDetailState, bool>(
              selector: (state) => state.loader,
              builder: (context, state) {
                return SubmitButton(
                  height: 48.pw,
                  onTap: onTap,
                  loading: state,
                  title: context.l10n?.startTrip ?? "",
                );
              }
            ),
          ),
        ],
      ) : Padding(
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
      ),
    );
  }
}
