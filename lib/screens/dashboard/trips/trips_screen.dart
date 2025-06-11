import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/notification/notification_screen.dart';

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  static const routeName = "trips";

  static Widget builder(BuildContext context) {
    return BlocProvider<TripsCubit>(
      create: (c) => TripsCubit(),
      child: TripsScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripsCubit, TripsState>(
      builder: (context, state) {
        return DefaultTabController(
          length: 3,
          child: Scaffold(
            body: Column(
              children: [
                /// AppBar
                AppBar2(
                  title: context.l10n?.myTrips ?? "",
                  onNotificationTap: () => {
                    context.navigator.pushNamed(NotificationScreen.routeName),
                  },
                  tabBarWidget: _buildTabBarContainer(
                    context,
                    context.read<TripsCubit>(),
                  ),
                ),

                ///Tab content
                _buildTabContent(context),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTabBarContainer(BuildContext context, TripsCubit provider) {
    final tabCount = 3;

    final tabWidth = Constants.isTablet
        ? (Constants.horizontalPadding - 5.6 * Constants.horizontalPadding) /
              tabCount
        : (Constants.figmaPageWidth - 5.5 * Constants.horizontalPadding) /
              tabCount;

    return SizedBox(
      // height: 32.pw,
      child: Stack(
        children: [
          /// Sliding background animation
          AnimatedPositioned(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeIn,
            left: tabWidth * provider.state.selectedIndex,
            top: 0,
            bottom: 0,
            width: tabWidth,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 15.pw),
              decoration: BoxDecoration(
                color: ColorRes.primary2,
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),

          /// Actual tabs
          Row(
            children: List.generate(tabCount, (index) {
              final isSelected = provider.state.selectedIndex == index;
              final text = [
                context.l10n?.today ?? "",
                context.l10n?.amTrips ?? "",
                context.l10n?.pmTrips ?? "",
              ][index];
              return Builder(
                builder: (tabContext) {
                  return InkWell(
                    onTap: () {
                      DefaultTabController.of(
                        tabContext,
                      ).animateTo(index); // optional sync
                      provider.changeTab(index);
                    },
                    child: _tabWidget(text, isSelected, context),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent(BuildContext context) {
    return Expanded(
      child: BlocBuilder<TripsCubit, TripsState>(
        builder: (context, state) {
          final direction = state.selectedIndex >= state.previousIndex
              ? 1.0
              : -1.0;

          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, animation) {
              final offsetAnimation = Tween<Offset>(
                begin: Offset(direction, 0),
                end: Offset.zero,
              ).animate(animation);

              return SlideTransition(
                position: offsetAnimation,
                child: FadeTransition(opacity: animation, child: child),
              );
            },

            child: [
              TripListWidget(key: const ValueKey(0)),
              TripListWidget(key: const ValueKey(1)),
              TripListWidget(key: const ValueKey(2)),
            ][state.selectedIndex],
          );
        },
      ),
    );
  }

  Widget _tabWidget(String? text, bool isSelected, BuildContext context) {
    return BlocBuilder<TripsCubit, TripsState>(
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.symmetric(
            vertical: Constants.isTablet ? 5.pw : 7.pw,
            horizontal: 16.pw,
          ),
          margin: EdgeInsets.only(right: 8.pw),
          decoration: BoxDecoration(
            color: isSelected ? ColorRes.primary2 : Colors.transparent,
            borderRadius: BorderRadius.circular(9999.pw),
            border: Border.all(
              color: isSelected ? Colors.transparent : ColorRes.borderColor,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            text ?? "",
            style: styleW400S14.copyWith(
              color: isSelected ? ColorRes.white : ColorRes.black,
              height: 0,
            ),
          ),
        );
      },
    );
  }
}
