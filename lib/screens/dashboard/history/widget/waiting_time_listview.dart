import 'package:lpr_driver/common/widget/buttons.dart';
import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/history/widget/special_instruction_popup.dart';

class WaitingTimeListview extends StatelessWidget {
  const WaitingTimeListview({super.key});

  @override
  Widget build(BuildContext context) {
    return
    /// Listview Builder
    BlocBuilder<HistoryCubit, HistoryState>(
      builder: (context, state) {
        return Expanded(
          child: CustomListView(
            itemCount: 3,
            separatorBuilder: (p0, p1) {
              return Divider(color: ColorRes.borderColor, height: 1);
            },
            itemBuilder: (context, ind) {
              return Container(
                padding: EdgeInsets.symmetric(vertical: 20.ph),
                child: Column(
                  children: [
                    Row(
                      children: [
                        /// Name Text
                        Text("Leslie Alexander", style: styleW700S20),

                        /// space
                        8.pw.spaceHorizontal,

                        /// Exclamation mark icon
                        InkWell(
                          onTap: () {
                            SpecialInstructionPopup.show(context: context);
                          },
                          child: SvgAsset(imagePath: AssetRes.roadIcon),
                        ),

                        /// space
                        if (state.isTimeStart) Spacer(),

                        /// Timer Container
                        if (state.isTimeStart)
                          InkWell(
                            onTap: () {
                              context.read<HistoryCubit>().toggleTimeStart();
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

                    Row(
                      children: [
                        /// Exclamation mark icon
                        SvgAsset(imagePath: AssetRes.homeIcon),

                        /// space
                        12.pw.spaceHorizontal,

                        /// Name Text
                        Flexible(
                          child: Text(
                            "2464 Royal Ln. Mesa, New Jersey 45463",
                            style: styleW400S16.copyWith(color: ColorRes.gray),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),

                    /// space
                    12.ph.spaceVertical,

                    Row(
                      children: [
                        /// Exclamation mark icon
                        SvgAsset(imagePath: AssetRes.clockIcon),

                        /// space
                        12.pw.spaceHorizontal,

                        /// Name Text
                        Flexible(
                          child: Text(
                            "${context.l10n?.pickup}: 08:05 AM",
                            style: styleW400S16.copyWith(color: ColorRes.gray),
                          ),
                        ),
                      ],
                    ),

                    /// space
                    16.ph.spaceVertical,

                    state.isTimeStart
                        ? Row(
                            children: [
                              Expanded(
                                child: SubmitButton(
                                  onTap: () {},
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
                                        // Your tap logic here
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          // 14.ph
                                          vertical: 16.ph,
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
                          )
                        : Ink(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: ColorRes.primary),
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(8),
                              onTap: () {
                                context.read<HistoryCubit>().toggleTimeStart();
                              },

                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 14.ph),
                                child: Center(
                                  child: Text(
                                    context.l10n?.startWaitingTime ?? "",
                                    style: styleW500S14.copyWith(
                                      color: ColorRes.primary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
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
