import 'package:lpr_driver/lpr_driver.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  static const routeName = "trips_details_history";

  static Widget builder(BuildContext context) {
    return BlocProvider<HistoryCubit>(
      create: (c) => HistoryCubit(),
      child: HistoryScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HistoryCubit, HistoryState>(
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.ph),
              child: Column(
                children: [
                  /// Back Button
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      decoration: BoxDecoration(
                        color: ColorRes.white,
                        borderRadius: BorderRadius.horizontal(
                          right: Radius.circular(30),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(
                              alpha: 0.1,
                            ), // subtle shadow
                            offset: Offset(0, 4), // horizontal, vertical
                            blurRadius: 10,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: Ink(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.horizontal(
                              right: Radius.circular(30),
                            ),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.horizontal(
                              right: Radius.circular(30),
                            ),
                            onTap: () {
                              context.navigator.pop();
                            },
                            child: Padding(
                              padding: EdgeInsets.only(
                                top: 8.ph,
                                right: 11.pw,
                                left: 8.pw,
                                bottom: 8.ph,
                              ),
                              child: SvgAsset(imagePath: AssetRes.backIcon),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  /// space
                  4.ph.spaceVertical,

                  /// Appbar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Dominion Day School", style: styleW700S24),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.pw,
                          vertical: 6.ph,
                        ),
                        decoration: BoxDecoration(
                          color: ColorRes.primary,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Text(
                          context.l10n?.pmTrip ?? "",
                          style: styleW500S14.copyWith(color: ColorRes.white),
                        ),
                      ),
                    ],
                  ),

                  /// space
                  22.ph.spaceVertical,

                  /// Next Stop Container
                  Container(
                    padding: EdgeInsets.all(16.pw),
                    decoration: BoxDecoration(
                      color: ColorRes.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: ColorRes.borderColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.l10n?.nextStop ?? "",
                          style: styleW600S16.copyWith(color: ColorRes.primary),
                        ),

                        /// space
                        8.ph.spaceVertical,

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Theresa Webb", style: styleW600S16),

                            Text(
                              "ETA: 5 mins",
                              style: styleW400S16.copyWith(
                                color: ColorRes.gray,
                              ),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            /// Address Text
                            Expanded(
                              child: Text(
                                "123 Oak Street, Springfiel",
                                style: styleW500S14.copyWith(
                                  color: ColorRes.gray,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),

                            /// space
                            8.pw.spaceHorizontal,

                            /// Road Icon
                            SvgAsset(imagePath: AssetRes.roadIcon),

                            /// space
                            8.pw.spaceHorizontal,

                            Text(
                              "2 miles",
                              style: styleW500S14.copyWith(
                                color: ColorRes.greyShade2,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  /// Listview Builder
                  WaitingTimeListview(),

                  /// space 
                  16.ph.spaceVertical,

                  Ink(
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

                  /// space
                  16.ph.spaceVertical,
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
