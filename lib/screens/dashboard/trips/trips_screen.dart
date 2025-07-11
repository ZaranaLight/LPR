import 'package:lpr_driver/lpr_driver.dart';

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
            body: StackedLoader(
              loading: state.loader,
              child: Column(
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

                  /// Tab content
                  _buildTabContent(context),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTabBarContainer(BuildContext context, TripsCubit provider) {
    final List<double> tabWidth = [
      Constants.isTablet ? 93 : 73,
      Constants.isTablet ? 106 : 86,
      Constants.isTablet ? 106 : 86,
    ];

    final List<String> tabTexts = [
      context.l10n?.today ?? "",
      context.l10n?.amTrips ?? "",
      context.l10n?.pmTrips ?? "",
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.only(right: 15, left: Constants.horizontalPadding),
      child: Stack(
        children: [
          /// Sliding background animation
          AnimatedPositioned(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeIn,
            left: provider.state.selectedIndex == 0
                ? 0
                : provider.state.selectedIndex == 1
                ? (tabWidth[0] + 8.pw)
                : (tabWidth[0] + 8.pw + tabWidth[1] + 8.pw),
            top: 0,
            bottom: 0,
            child: Container(
              width: tabWidth[provider.state.selectedIndex],
              decoration: BoxDecoration(
                color: ColorRes.primary2,
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),

          /// Actual tabs
          Row(
            children: List.generate(3, (index) {
              final isSelected = provider.state.selectedIndex == index;
              final text = tabTexts[index];
              return Builder(
                builder: (tabContext) {
                  return InkWell(
                    onTap: () {
                      provider.changeTab(index);
                      provider.setTimeFrame(
                        index == 0
                            ? TripLoadType.all.name
                            : index == 1
                            ? TripLoadType.am.name
                            : TripLoadType.pm.name,
                      );
                    },
                    child: _tabWidget(
                      text,
                      isSelected,
                      context,
                      tabWidth[index],
                    ),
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
              TripListWidget(
                screenFrom: 'trips',
                loader: state.loader,
                key: const ValueKey(0),
                isFromTripsScreen: true,
                routesList: state.routesList,
              ),
              TripListWidget(
                screenFrom: 'trips',
                loader: state.loader,
                key: const ValueKey(1),
                isFromTripsScreen: true,
                routesList: state.routesList,
              ),
              TripListWidget(
                screenFrom: 'trips',
                loader: state.loader,
                key: const ValueKey(2),
                isFromTripsScreen: true,
                routesList: state.routesList,
              ),
            ][state.selectedIndex],
          );
        },
      ),
    );
  }

  Widget _tabWidget(
    String? text,
    bool isSelected,
    BuildContext context,
    double width,
  ) {
    return BlocBuilder<TripsCubit, TripsState>(
      builder: (context, state) {
        return Container(
          width: width,
          padding: EdgeInsets.symmetric(
            vertical: Constants.isTablet ? 5.ph : 7.ph,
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
