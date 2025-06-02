import 'package:lpr_driver/lpr_driver.dart';

class SpecialInstructionPopup extends StatelessWidget {
  const SpecialInstructionPopup({super.key});

  static void show({required BuildContext context}) {
    showDialog(
      context: context,
      builder: (context) => const SpecialInstructionPopup(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: Constants.horizontalPadding,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      contentPadding: EdgeInsets.all(16.ph),
      content: Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title
              Padding(
                padding: EdgeInsets.only(top: 7.ph),
                child: Text(
                  context.l10n?.specialInstructions ?? "",
                  style: styleW700S16,
                ),
              ),

              /// Space
              16.ph.spaceVertical,

              /// Bullet Points
              _buildBulletPoint(
                context
                        .l10n
                        ?.studentMustBeGivenToCaregiverUponArrivalToSchoolOrHome ??
                    "",
              ),

              _buildBulletPoint(context.l10n?.handToHandTransferOnly ?? ""),

              _buildBulletPoint(
                context
                        .l10n
                        ?.makeSureChildLocksAreEngagedWhileTransportingStudentAtAllTimes ??
                    "",
              ),

              _buildBulletPoint(
                context.l10n?.adultMustTakeStudentFromVehicleInThePM ?? "",
              ),

              /// Space
              14.ph.spaceVertical,

              /// Bottom Row
              _buildRow(
                title: context.l10n?.driverAssistant ?? "",
                value: "John",
              ),
              _buildRow(
                title: context.l10n?.wheelChairRequired ?? "",
                value: "Yes",
              ),
              _buildRow(
                title: context.l10n?.boosterSeatRequired ?? "",
                value: "No",
              ),
              _buildRow(
                title: context.l10n?.hardPartitionRequired ?? "",
                value: "No",
              ),
              _buildRow(
                title: context.l10n?.safetyVestRequired ?? "",
                value: "No",
              ),
              _buildRow(
                title: context.l10n?.additionalStudent ?? "",
                value: "Tyson",
              ),
            ],
          ),

          /// Close Button
          Positioned(
            right: -5.pw,
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () => context.navigator.pop(),
              child: Padding(
                padding: EdgeInsets.all(8.pw),
                child: SvgAsset(imagePath: AssetRes.closeIcon, height: 20.ph),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.ph),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("\u2022 ", style: styleW400S12.copyWith(color: ColorRes.gray2)),
          Expanded(
            child: Text(
              text,
              style: styleW400S12.copyWith(color: ColorRes.gray2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow({required String title, required String value}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.ph),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: styleW400S12.copyWith(color: ColorRes.gray2)),
          Text(value, style: styleW500S12),
        ],
      ),
    );
  }
}
