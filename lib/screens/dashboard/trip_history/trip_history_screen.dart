import 'package:lpr_driver/lpr_driver.dart';

class TripHistoryScreen extends StatelessWidget {
  const TripHistoryScreen({super.key});

  static const routeName = "trip_history";

  static Widget builder(BuildContext context) {
    return BlocProvider<TripHistoryCubit>(
      create: (c) => TripHistoryCubit(),
      child: TripHistoryScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripHistoryCubit, TripHistoryState>(
      builder: (context, state) {
        return Scaffold(
          body: Column(
            children: [
              /// AppBar
              AppBar2(
                title: context.l10n?.tripsHistory ?? "",
                tabBarWidget: SizedBox(
                  width: 100.h,
                  child: Wrap(
                    runSpacing: 5.pw,
                    spacing: 8.pw,
                    children: [
                      /// Date Range Button
                      appBarButton(
                        title:
                            state.rangeStart != null && state.rangeEnd != null
                            ? formatDateRange(
                                state.rangeStart!,
                                state.rangeEnd!,
                              )
                            : context.l10n?.mmddyy ?? "",
                        onTap: () {
                          context
                              .read<TripHistoryCubit>()
                              .showCustomDateRangePicker(context);
                        },
                        isIconShow: true,
                        isSelectedTab: false,
                      ),

                      /// AM/PM Trip Toggle Buttons
                      Row(
                        spacing: 8.pw,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          appBarButton(
                            title: context.l10n?.amTrips ?? "",
                            onTap: () {
                              context.read<TripHistoryCubit>().toggleAmTrip();
                            },
                            isIconShow: false,
                            isSelectedTab: state.isAmSelected,
                          ),

                          appBarButton(
                            title: context.l10n?.pmTrip ?? "",
                            onTap: () {
                              context.read<TripHistoryCubit>().togglePmTrip();
                            },
                            isSelectedTab: state.isPmSelected,
                            isIconShow: false,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              /// Space
              8.ph.spaceVertical,

              Expanded(
                child: CustomListView(
                  itemCount: 2,
                  padding: EdgeInsets.symmetric(horizontal: Constants.horizontalPadding),
                  itemBuilder: (ctx, ind) {
                    return TripCell(
                      onTap: () {
                        context.navigator.pushNamed(
                          TripsHistoryDetailScreen.routeName,
                        );
                      },
                      // status: TripStatus.upcoming,
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget appBarButton({
    required String title,
    required Function()? onTap,
    required bool isIconShow,
    required bool isSelectedTab,
  }) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          border: Border.all(color: ColorRes.borderColor),
          borderRadius: BorderRadius.circular(30),
          color: isSelectedTab ? ColorRes.primary : ColorRes.white,
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.pw, vertical: 6.ph),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    title,
                    style: styleW400S14.copyWith(
                      color: isSelectedTab ? ColorRes.white : ColorRes.black,
                    ),
                  ),
                ),

                if (isIconShow) 12.pw.spaceHorizontal,

                if (isIconShow) SvgAsset(imagePath: AssetRes.calenderIcon),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
