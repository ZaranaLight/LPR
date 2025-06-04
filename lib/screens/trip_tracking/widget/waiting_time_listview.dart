import 'package:info_popup/info_popup.dart';
import 'package:lpr_driver/lpr_driver.dart';

class WaitingTimeListview extends StatelessWidget {
  const WaitingTimeListview({super.key});

  @override
  Widget build(BuildContext context) {
    return
    /// Listview Builder
    BlocBuilder<TripTrackingCubit, TripTrackingState>(
      builder: (context, state) {
        return Expanded(
          child: CustomListView(
            itemCount: state.statusList.length,
            separatorBuilder: (p0, p1) {
              return Divider(color: ColorRes.borderColor, height: 1);
            },
            itemBuilder: (context, ind) {
              final item = state.statusList[ind];
              return Container(
                padding: EdgeInsets.symmetric(vertical: 20.ph),
                child: Column(
                  children: [
                    /// Row for Name and Road Icon
                    Row(
                      children: [
                        /// Name Text
                        Text(item["name"], style: styleW700S20),

                        /// space
                        8.pw.spaceHorizontal,

                        /// Exclamation mark icon
                        InkWell(
                          onTap: () {
                            SpecialInstructionPopup.show(context: context);
                          },
                          child: Image.asset(
                            AssetRes.circleExclamationIcon,
                            height: 16.ph,
                          ),
                        ),

                        /// space
                        if (item['status'] == 0) Spacer(),

                        /// Timer Container
                        if (item['status'] == 0)
                          InkWell(
                            onTap: () {
                              context.read<TripTrackingCubit>().toggleTimeStart();
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 6.ph,
                                horizontal: 11.pw,
                              ),
                              decoration: BoxDecoration(
                                color: ColorRes.lightGreen,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Text(
                                "09:59",
                                style: styleW400S16.copyWith(
                                  color: ColorRes.darkGreen,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),

                    /// space
                    16.ph.spaceVertical,

                    /// Address Row
                    Row(
                      children: [
                        /// Exclamation mark icon
                        SvgAsset(imagePath: AssetRes.locationIcon),

                        /// space
                        12.pw.spaceHorizontal,

                        /// Name Text
                        Flexible(
                          child: Text(
                            item["add"],
                            style: styleW400S16.copyWith(color: ColorRes.gray),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),

                    /// space
                    12.ph.spaceVertical,

                    /// Pickup Time Row
                    Row(
                      children: [
                        InfoPopupWidget(
                          customContent: () => ConstrainedBox(
                            constraints: BoxConstraints(
                              minWidth: 200,
                              maxWidth: 100.w,
                            ),
                            child: Container(
                              padding: EdgeInsets.all(16.ph),
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                              ),
                              decoration: BoxDecoration(
                                color: ColorRes.lightRed,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: ColorRes.darkRed),
                              ),
                              child: Row(
                                children: [
                                  SvgAsset(
                                    imagePath: AssetRes.redSquareExclamation,
                                  ),

                                  12.pw.spaceHorizontal,

                                  Expanded(
                                    child: Text(
                                      "You should wait for more minutes before pickup.",
                                      style: styleW400S16.copyWith(
                                        color: ColorRes.black5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          arrowTheme: const InfoPopupArrowTheme(
                            arrowSize: Size(0, 0),
                          ),
                          dismissTriggerBehavior:
                              PopupDismissTriggerBehavior.onTapArea,
                          areaBackgroundColor: Colors.transparent,
                          indicatorOffset: Offset.zero,
                          contentOffset: Offset.zero,

                          child: SvgAsset(imagePath: AssetRes.clockIcon),
                        ),

                        /// space
                        12.pw.spaceHorizontal,

                        /// Name Text
                        Flexible(
                          child: Text(
                            "${context.l10n?.pickup}: ${item["pickupTime"]}",
                            style: styleW400S16.copyWith(color: ColorRes.gray),
                          ),
                        ),
                      ],
                    ),

                    /// space
                    16.ph.spaceVertical,

                    if (item['status'] == 1)
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              "${context.l10n?.pickedUP} : ${item["pickupTime"]}",
                              style: styleW400S16.copyWith(
                                color: ColorRes.darkGreen,
                              ),
                            ),
                          ),

                          Expanded(
                            child: SubmitButton(
                              onTap: () {},
                              title: context.l10n?.dropOff,
                            ),
                          ),
                        ],
                      ),

                    if (item['status'] == 2)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "${context.l10n?.noShow} : ${item["pickupTime"]}",
                          style: styleW400S16.copyWith(color: ColorRes.darkRed),
                        ),
                      ),

                    if (item['status'] == 0)
                      Row(
                        children: [
                          Expanded(
                            child: SubmitButton(
                              onTap: () {
                                context
                                    .read<TripTrackingCubit>()
                                    .updateStatusToPickUp(ind, 1);
                              },
                              title: context.l10n?.pickup,
                            ),
                          ),

                          /// space
                          12.pw.spaceHorizontal,

                          Expanded(
                            child: Material(
                              color: Colors.transparent,
                              child: Ink(
                                decoration: BoxDecoration(
                                  color: ColorRes.lightRed,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(8),
                                  onTap: () {
                                    NoShowPopup.show(
                                      context: context,
                                      onYes: () {
                                        context
                                            .read<TripTrackingCubit>()
                                            .updateStatusToPickUp(ind, 2);
                                        Navigator.pop(context);
                                      },
                                    );
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 13.ph,
                                    ),
                                    child: Center(
                                      child: Text(
                                        context.l10n?.noShow ?? "",
                                        style: styleW500S16.copyWith(
                                          color: ColorRes.darkRed,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
