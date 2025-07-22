import 'package:lpr_driver/lpr_driver.dart';

void showCustomToast(String msg, {bool? error}) {
  Widget widget() {
    final topSafeArea = Constants.safeAreaPadding.top;

    Color toastColor = error == true ? ColorRes.red : ColorRes.green;
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(
            top: topSafeArea + 2.ph,
            left: 10.pw,
            right: 10.pw,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: ColorRes.white,
            boxShadow: [
              BoxShadow(
                offset: const Offset(0, 16),
                blurRadius: 24,
                color: ColorRes.black.withValues(alpha: 0.14),
              ),
              BoxShadow(
                offset: const Offset(0, 6),
                blurRadius: 30,
                color: ColorRes.black.withValues(alpha: 0.12),
              ),
              BoxShadow(
                offset: const Offset(0, 8),
                blurRadius: 10,
                color: ColorRes.black.withValues(alpha: 0.2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// Space
                    SizedBox(height: 15.pw),

                    Row(
                      children: [
                        /// Space
                        SizedBox(width: 16.pw),

                        /// Icon
                        Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: ColorRes.greyShade2,
                          ),
                          padding: EdgeInsets.all(4.pw),
                          child: SvgAsset(
                            imagePath: error == true
                                ? AssetRes.closeIcon
                                : AssetRes.checkIcon,
                            height: Constants.horizontalPadding,
                            color: ColorRes.white,
                          ),
                        ),

                        /// Space
                        SizedBox(width: 15.pw),

                        /// Message
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                error == true ? "Error" : "Success",
                                style: styleW700S17.copyWith(
                                  color: ColorRes.black,
                                ),
                              ),

                              /// Space
                              const SizedBox(height: 2),

                              /// Message Text
                              Text(
                                msg,
                                style: styleW400S13.copyWith(
                                  color: ColorRes.black2,
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// Space
                        SizedBox(width: 15.pw),
                      ],
                    ),

                    /// Space
                    SizedBox(height: 15.pw),

                    Container(
                      height: 3,
                      width: 100.w,
                      decoration: BoxDecoration(
                        color: toastColor,
                        boxShadow: [
                          BoxShadow(
                            offset: const Offset(-5, 0),
                            blurRadius: 5,
                            spreadRadius: 1,
                            color: toastColor,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: -65.pw,
                  left: -74.pw,
                  child: Container(
                    height: 212.pw,
                    width: 212.pw,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: error == true
                            ? [
                                ColorRes.red.withValues(alpha: 0.12),
                                ColorRes.red.withValues(alpha: 0),
                              ]
                            : [
                                ColorRes.green.withValues(alpha: 0.12),
                                ColorRes.green.withValues(alpha: 0),
                              ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  showToastWidget(
    widget(),
    duration: const Duration(seconds: 3),
    handleTouch: true,
    dismissOtherToast: true,
  );
}

void showCustomTripToast({required String msg, required String icon, required TextStyle textStyle, required bool success, required bool isSVGIcon}) {
  Widget widget() {
    Color borderColor = success ? ColorRes.beige : ColorRes.red5;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: EdgeInsets.only(
              left: 24.pw,
              right: 24.pw,
            ),
            padding: EdgeInsetsGeometry.symmetric(horizontal: 16.pw, vertical: 12.ph),
            decoration: BoxDecoration(
              border: Border.all(color: borderColor),
              borderRadius: BorderRadius.circular(8.ph),
              color: success ? ColorRes.white : ColorRes.lightRed3,
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, 16),
                  blurRadius: 20,
                  spreadRadius: -8,
                  color: ColorRes.black.withValues(alpha: 0.1),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.ph),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      /// Icon
                      Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                        padding: EdgeInsets.all(4.pw),
                        child: isSVGIcon ? SvgAsset(
                          imagePath: icon,
                          height: Constants.horizontalPadding,
                        ) : AssetsImg(
                          imagePath: icon,
                          height: Constants.horizontalPadding,
                        ),
                      ),

                      /// Space
                      SizedBox(width: 15.pw),

                      /// Message
                      Flexible(
                        child: Text(
                          msg,
                          style: textStyle.copyWith(
                            color: ColorRes.black2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  showToastWidget(
    widget(),
    duration: const Duration(seconds: 3),
    handleTouch: true,
    position: ToastPosition.center,
    dismissOtherToast: true,
  );
}

void showCustomDetailToast({required BuildContext context, List<AddOnsYesNo> addOns = const []}) {

  AddOnsYesNo? checkAddon(String addOnName) {
    return addOns.firstWhereOrNull((addOn) => addOn.rideAddOnName == addOnName);
  }

  Widget buildBulletPoint(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 3.ph),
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

  Widget buildRow({required String title, required String value}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 3.ph),
      child: Row(
        children: [
          Text(title, style: styleW400S12.copyWith(color: ColorRes.gray2)),
          2.pw.spaceHorizontal,
          Text(value, style: styleW500S12),
        ],
      ),
    );
  }

  Widget widget(BuildContext context) {

    bool handToHandTransferOnly = checkAddon('Hand to Hand Transfer')?.addOnChecked ?? false;

    bool childLock = checkAddon('Child Lock')?.addOnChecked ?? false;

    bool parentOrGuardianMustBePresent = checkAddon('Parent or Guardian must be present')?.addOnChecked ?? false;

    bool femaleDriverOnly = checkAddon('Female Driver Only')?.addOnChecked ?? false;

    bool safetyVest = checkAddon('Safety Vest')?.addOnChecked ?? false;

    bool maleDriverOnly = checkAddon('Male Driver Only')?.addOnChecked ?? false;

    bool boosterSeat = checkAddon('Booster Seat')?.addOnChecked ?? false;

    bool hardPartition = checkAddon('Hard Partition')?.addOnChecked ?? false;

    bool seatBeltGuard = checkAddon('Seat Belt Guard')?.addOnChecked ?? false;

    bool watchStudentEnterBuilding = checkAddon('Watch Student enter Building')?.addOnChecked ?? false;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 42.pw),
            padding: EdgeInsetsGeometry.only(top: 16.pw, left: 16.pw, right: 16.pw, bottom: 12.pw),
            decoration: BoxDecoration(
              color: ColorRes.white,
              borderRadius: BorderRadius.circular(16.ph),
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, 25),
                  blurRadius: 50,
                  spreadRadius: 0,
                  color: ColorRes.black.withValues(alpha: 0.25),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.ph),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Title
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        context.l10n?.specialInstructions ?? "",
                        style: styleW700S16,
                      ),

                      10.pw.spaceHorizontal,

                      InkWell(
                        onTap: () {
                          dismissAllToast(showAnim: true);
                        },
                        child: Padding(
                          padding: EdgeInsetsGeometry.all(10.pw),
                          child: SvgAsset(
                            imagePath: AssetRes.closeIcon,
                            height: 15.ph,
                          ),
                        ),
                      ),
                    ],
                  ),

                  /// Space
                  16.ph.spaceVertical,

                  /// Bullet Points

                  handToHandTransferOnly ? buildBulletPoint(context.l10n?.studentMustBeGivenToCaregiverUponArrivalToSchoolOrHome ?? "") : const SizedBox(),

                  childLock ? buildBulletPoint(context.l10n?.makeSureChildLocksAreEngagedWhileTransportingStudentAtAllTimes ?? "") : const SizedBox(),

                  parentOrGuardianMustBePresent ? buildBulletPoint(context.l10n?.adultMustTakeStudentFromVehicleInThePM ?? "") : const SizedBox(),

                  /// Space or empty widget
                  handToHandTransferOnly || childLock || parentOrGuardianMustBePresent ? 20.ph.spaceVertical : const SizedBox(),

                  /// Bottom Row
                  buildRow(
                    title: context.l10n?.femaleDriverOnlyRequired ?? "",
                    value: (femaleDriverOnly ? context.l10n?.yes : context.l10n?.no) ?? '',
                  ),
                  buildRow(
                    title: context.l10n?.safetyVestRequired ?? "",
                    value: (safetyVest ? context.l10n?.yes : context.l10n?.no) ?? '',
                  ),
                  buildRow(
                    title: context.l10n?.maleDriverOnlyRequired ?? "",
                    value: (maleDriverOnly ? context.l10n?.yes : context.l10n?.no) ?? '',
                  ),
                  buildRow(
                    title: context.l10n?.boosterSeatRequired ?? "",
                    value: (boosterSeat ? context.l10n?.yes : context.l10n?.no) ?? '',
                  ),
                  buildRow(
                    title: context.l10n?.hardPartitionRequired ?? "",
                    value: (hardPartition ? context.l10n?.yes : context.l10n?.no) ?? '',
                  ),
                  buildRow(
                    title: context.l10n?.seatBelfGuardRequired ?? "",
                    value: (seatBeltGuard ? context.l10n?.yes : context.l10n?.no) ?? '',
                  ),
                  buildRow(
                    title: context.l10n?.handToHandTransferRequired ?? "",
                    value: (handToHandTransferOnly ? context.l10n?.yes : context.l10n?.no) ?? '',
                  ),
                  buildRow(
                    title: context.l10n?.parentOrGuardianMustBePresentRequired ?? "",
                    value: (parentOrGuardianMustBePresent ? context.l10n?.yes : context.l10n?.no) ?? '',
                  ),
                  buildRow(
                    title: context.l10n?.watchStudentEnterBuildingRequired ?? "",
                    value: (watchStudentEnterBuilding ? context.l10n?.yes : context.l10n?.no) ?? '',
                  ),
                  buildRow(
                    title: context.l10n?.childLockRequired ?? "",
                    value: (childLock ? context.l10n?.yes : context.l10n?.no) ?? '',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  showToastWidget(
    context: context,
    widget(context),
    handleTouch: true,
    duration: 3000.milliseconds,
    position: ToastPosition.center,
    dismissOtherToast: true,
  );
}
