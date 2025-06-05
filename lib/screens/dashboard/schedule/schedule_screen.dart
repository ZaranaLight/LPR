import 'package:lpr_driver/common/widget/appbar2.dart';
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
              /// AppBar
              AppBar2(
                title: context.l10n?.scheduledTrips ?? "",
                tabBarWidget: Row(
                  children: [
                    appBarButton(
                      title: context.l10n?.mmddyy ?? "",
                      onTap: () {
                        context.read<ScheduleCubit>().showCustomDateRangePicker(
                          context,
                        );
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
                        context.navigator.pushNamed(
                          ScheduleDetailScreen.routeName,
                        );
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
