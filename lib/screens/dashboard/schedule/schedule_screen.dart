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
          body: Column(
            children: [
              /// App Bar Container
              Container(
                padding: EdgeInsets.only(right: 24.pw, left: 24.pw, top: 60.ph),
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
                  children: [
                    /// App Bar Title
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          context.l10n?.scheduledTrips ?? "",
                          style: styleW700S24,
                        ),

                        // Material(
                        //   color: Colors.transparent,
                        //   child: InkWell(
                        //     borderRadius: BorderRadius.circular(8),
                        //     onTap: () {
                        //       // Your tap action
                        //     },
                        //     child: Padding(
                        //       padding: const EdgeInsets.all(8.0),
                        //       child: SvgAsset(
                        //         imagePath: AssetRes.notificationIcon,
                        //       ),
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),

                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     /// Title
                    //     Expanded(
                    //       child: Text(
                    //         context.l10n?.scheduledTrips ?? "",
                    //         style: styleW700S24.copyWith(
                    //           color: ColorRes.black2,
                    //         ),
                    //       ),
                    //     ),
                    //
                    //     /// Notification Icon
                    //     SvgAsset(imagePath: AssetRes.notificationIcon),
                    //   ],
                    // ),

                    // space
                    24.ph.spaceVertical,

                    Row(
                      children: [
                        appBarButton(
                          title: context.l10n?.mmddyy ?? "",
                          onTap: () {
                            context
                                .read<ScheduleCubit>()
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

                    // space
                    16.ph.spaceVertical,
                  ],
                ),
              ),

              /// Space
              8.ph.spaceVertical,

              /// Trip List
              Expanded(
                child: CustomListView(
                  itemCount: 20,
                  padding: EdgeInsets.only(
                    left: 24.pw,
                    right: 24.pw,
                    bottom: Constants.safeAreaPadding.bottom,
                  ),
                  itemBuilder: (ctx, ind) {
                    return TripCell(
                      onTap: () {
                        context.navigator.pushNamed(HistoryScreen.routeName);
                      },
                      status: TripStatus.active,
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
