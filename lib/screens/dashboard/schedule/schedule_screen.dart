import 'package:lpr_driver/lpr_driver.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  static const routeName = "schedule";

  static Widget builder(BuildContext context) {
    return BlocProvider<ScheduleCubit>(
      create: (c) => ScheduleCubit(),
      child: ScheduleScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ScheduleCubit, ScheduleState>(
      builder: (context, state) {
        return Scaffold(
          body: StackedLoader(
            loading: state.loader,
            child: Column(
              children: [
                /// AppBar
                AppBar2(
                  title: context.l10n?.scheduledTrips ?? "",
                  tabBarWidget: SizedBox(
                    width: 100.w,
                    child: Wrap(
                      spacing: 8.pw,
                      runSpacing: 5.pw,
                      children: [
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
                                .read<ScheduleCubit>()
                                .showCustomDateRangePicker(context);
                          },
                          isIconShow: true,
                          isSelectedTab: false,
                        ),

                        Row(
                          spacing: 8.pw,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            appBarButton(
                              title: context.l10n?.amTrips ?? "",
                              onTap: () {
                                context.read<ScheduleCubit>().toggleAmTrip();
                              },
                              isIconShow: false,
                              isSelectedTab: state.isAmSelected,
                            ),

                            appBarButton(
                              title: context.l10n?.pmTrip ?? "",
                              onTap: () {
                                context.read<ScheduleCubit>().togglePmTrip();
                              },
                              isIconShow: false,
                              isSelectedTab: state.isPmSelected,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                /// Space
                8.ph.spaceVertical,

                /// Trip List
                Expanded(
                  child: CustomListView(
                    itemCount: 20,
                    padding: EdgeInsets.only(
                      left: Constants.horizontalPadding,
                      right: Constants.horizontalPadding,
                      bottom: Constants.safeAreaPadding.bottom,
                    ),
                    itemBuilder: (ctx, ind) {
                      return TripCell(
                        onTap: () {
                          context.navigator.pushNamed(
                            TripDetailScreen.routeName,
                            arguments: true,
                          );
                        },
                        // status: TripStatus.active,
                      );
                    },
                  ),
                ),
              ],
            ),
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
