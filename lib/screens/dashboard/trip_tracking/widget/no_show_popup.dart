import 'package:lpr_driver/lpr_driver.dart';

class NoShowPopup extends StatelessWidget {
  final VoidCallback onYes;
  const NoShowPopup({super.key, required this.onYes});

  static void show({
    required BuildContext context,
    required VoidCallback onYes,
  }) {
    showDialog(
      context: context,
      builder: (context) => NoShowPopup(onYes: onYes),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: Constants.horizontalPadding,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      contentPadding: EdgeInsets.all(Constants.horizontalPadding),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Title
          Text(context.l10n?.noShow ?? "", style: styleW500S24),

          /// Space
        Constants.horizontalPadding.spaceVertical,

          Text(
            context.l10n?.areYouSureYouWantToMarkThisStudentAsNoShow ?? "",
            style: styleW400S16.copyWith(color: ColorRes.black2),
          ),

          /// Space
          7.ph.spaceVertical,

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              /// No Text Button
              Ink(
                decoration: BoxDecoration(color: Colors.transparent),
                child: InkWell(
                  borderRadius: BorderRadius.circular(5),
                  onTap: () {
                    context.navigator.pop();
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.pw,
                      vertical: 5.ph,
                    ),
                    child: Text(
                      context.l10n?.no ?? "",
                      style: styleW500S16.copyWith(color: ColorRes.primary),
                    ),
                  ),
                ),
              ),

              /// Space
              14.ph.spaceHorizontal,

              /// Yes Text Button
              Ink(
                decoration: BoxDecoration(color: Colors.transparent),
                child: InkWell(
                  borderRadius: BorderRadius.circular(5),
                  onTap: onYes,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.pw,
                      vertical: 5.ph,
                    ),
                    child: Text(
                      context.l10n?.yes ?? "",
                      style: styleW500S16.copyWith(color: ColorRes.primary),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
