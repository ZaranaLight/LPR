import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/schedule/cubit/schedule_cubit.dart';
import 'package:lpr_driver/screens/dashboard/schedule/cubit/schedule_state.dart';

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
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          context.l10n?.scheduledTrips ?? "",
                          style: styleW700S24,
                        ),

                        SvgAsset(imagePath: AssetRes.notificationIcon),
                      ],
                    ),

                    // space
                    24.ph.spaceVertical,

                    Row(
                      children: [
                        appBarButton(
                          title: context.l10n?.mmddyy ?? "",
                          onTap: () {},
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

              Expanded(
                child: CustomListView(
                  itemCount: 2,
                  padding: EdgeInsets.symmetric(horizontal: 24.pw),
                  itemBuilder: (ctx, ind) {
                    return Container(
                      margin: EdgeInsets.symmetric(vertical: 8.ph),
                      padding: EdgeInsets.all(20.pw),
                      decoration: BoxDecoration(
                        color: ColorRes.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: ColorRes.borderColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Dominion Day School", style: styleW700S20),

                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.pw,
                                  vertical: 5.ph,
                                ),
                                decoration: BoxDecoration(
                                  color: ColorRes.borderColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  context.l10n?.upcoming ?? "",
                                  style: styleW400S12.copyWith(
                                    color: ColorRes.darkGrey,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          /// space
                          8.ph.spaceVertical,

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
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.pw, vertical: 6.ph),
        decoration: BoxDecoration(
          border: Border.all(color: ColorRes.borderColor),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Text(title, style: styleW400S14),

            /// space
            if (isIconShow) 12.pw.spaceHorizontal,

            if (isIconShow) SvgAsset(imagePath: AssetRes.calenderIcon),
          ],
        ),
      ),
    );
  }
}
