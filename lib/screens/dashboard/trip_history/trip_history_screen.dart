import 'package:lpr_driver/common/widget/appbar2.dart';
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
              /// App Bar Container
              Container(
                padding: EdgeInsets.only(right: 16.pw, left: 24.pw, top: 60.ph),
                decoration: BoxDecoration(
                  color: ColorRes.white,
                  border: Border.all(color: ColorRes.borderColor),
                  boxShadow: [
                    BoxShadow(
                      color: ColorRes.black.withValues(alpha: 0.05),
                      // Color with opacity
                      offset: Offset(0, 1),
                      // x = 0, y = 4
                      blurRadius: 2,
                      // blur = 10
                      spreadRadius: 0, // spread = 0
                    ),
                  ],
                ),
                child: Column(
              /// AppBar
              AppBar2(
                title: context.l10n?.myTrips ?? "",
                tabBarWidget: Row(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          context.l10n?.tripsHistory ?? "",
                          style: styleW700S24,
                        ),

                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8),
                            onTap: () {
                              // Your tap action
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgAsset(
                                imagePath: AssetRes.notificationIcon,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // space
                    24.ph.spaceVertical,

                    Row(
                      children: [
                        appBarButton(
                          title: context.l10n?.mmddyy ?? "",
                          onTap: () {
                            context
                                .read<TripHistoryCubit>()
                                .showCustomDateRangePicker(context);
                          },
                          isIconShow: true,
                        ),
                    appBarButton(
                      title: context.l10n?.mmddyy ?? "",
                      onTap: () {
                        context
                            .read<TripHistoryCubit>()
                            .showCustomDateRangePicker(context);
                      },
                      isIconShow: true,
                    ),

                    /// space
                    12.pw.spaceHorizontal,

                    appBarButton(
                      title: context.l10n?.amTrips ?? "",
                      onTap: () {},
                      isIconShow: false,
                    ),

                    /// space
                    12.pw.spaceHorizontal,

                    appBarButton(
                      title: context.l10n?.pmTrip ?? "",
                      onTap: () {},
                      isIconShow: false,
                    ),
                  ],
                ),
              ),

              /// Space
              8.ph.spaceVertical,

              Expanded(
                child: CustomListView(
                  itemCount: 2,
                  padding: EdgeInsets.symmetric(horizontal: 24.pw),
                  itemBuilder: (ctx, ind) {
                    return TripCell(
                      onTap: () {
                        context.navigator.pushNamed(
                          TripsHistoryDetailScreen.routeName,
                        );
                      },
                      status: TripStatus.upcoming,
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
  }) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          border: Border.all(color: ColorRes.borderColor),
          borderRadius: BorderRadius.circular(30),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.pw, vertical: 6.ph),
            child: Row(
              children: [
                Text(title, style: styleW400S14),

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
