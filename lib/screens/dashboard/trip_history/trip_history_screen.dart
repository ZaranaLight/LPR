import 'package:lpr_driver/lpr_driver.dart';

class TripHistoryScreen extends StatelessWidget {
  const TripHistoryScreen({super.key});

  static const routeName = "trip_history_screen";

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
          body: StackedLoader(
            loading: state.loader,
            child: Column(
              children: [
                /// AppBar
                AppBar2(
                  title: context.l10n?.tripsHistory ?? "",
                  tabBarWidget: _buildTabBarContainer(
                    context,
                    context.read<TripHistoryCubit>(),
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

  // Widget appBarButton({
  //   required String title,
  //   required Function()? onTap,
  //   required bool isIconShow,
  //   required bool isSelectedTab,
  // }) {
  //   return Material(
  //     color: Colors.transparent,
  //     child: Ink(
  //       decoration: BoxDecoration(
  //         border: Border.all(color: ColorRes.borderColor),
  //         borderRadius: BorderRadius.circular(30),
  //         color: isSelectedTab ? ColorRes.primary : ColorRes.white,
  //       ),
  //       child: InkWell(
  //         borderRadius: BorderRadius.circular(30),
  //         onTap: onTap,
  //         child: Padding(
  //           padding: EdgeInsets.symmetric(horizontal: 16.pw, vertical: 6.ph),
  //           child: Row(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               Flexible(
  //                 child: Text(
  //                   title,
  //                   style: styleW400S14.copyWith(
  //                     color: isSelectedTab ? ColorRes.white : ColorRes.black,
  //                   ),
  //                 ),
  //               ),
  //
  //               if (isIconShow) 12.pw.spaceHorizontal,
  //
  //               if (isIconShow) SvgAsset(imagePath: AssetRes.calenderIcon),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }
  Widget _buildTabBarContainer(BuildContext context, TripHistoryCubit provider) {

    return BlocBuilder<TripHistoryCubit, TripHistoryState>(
      bloc: context.read<TripHistoryCubit>(),
      builder: (context, state) {
        final List<String> tabTexts = [
          state.startDate != null && state.endDate != null ?
          formatDateRange(state.startDate!, state.endDate!) :
          context.l10n?.mmddyy ?? "",
          context.l10n?.amTrips ?? "",
          context.l10n?.pmTrips ?? "",
        ];

        final List<double> tabWidth = [
          Constants.isTablet ?
          tabTexts[0].length * (tabTexts[0].length < 10 ? 15 : 9) + 20 :
          tabTexts[0].length * (tabTexts[0].length < 10 ? 15 : 9),
          Constants.isTablet ? 106 : 86,
          Constants.isTablet ? 106 : 86,
        ];

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.only(
            right: 18.pw,
            left: Constants.horizontalPadding,
          ),
          child: Stack(
            children: [
              /// Sliding background animation
              AnimatedPositioned(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeIn,
                left: state.selectedIndex == 0 ? 0 : state.selectedIndex == 1 ? (tabWidth[0] + 8.pw) : (tabWidth[0] + 8.pw + tabWidth[1] + 8.pw),
                top: 0,
                bottom: 0,
                child: Container(
                  width: tabWidth[state.selectedIndex],
                  decoration: BoxDecoration(
                    color: ColorRes.primary2,
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),

              /// Actual tabs
              SizedBox(
                height: 32.ph,
                child: Row(
                  children: List<Widget>.generate(3, (index) {
                    final isSelected = state.selectedIndex == index;
                    final text = tabTexts[index];
                    return Builder(
                      builder: (tabContext) {
                        return InkWell(
                          onTap: () async {
                            // DefaultTabController.of(tabContext).animateTo(index); // optional sync
                            provider.changeTab(index);

                            if(index == 0) {
                              await provider.showCustomDateRangePicker(context);
                            }

                            provider.setTimeFrame(
                              index == 0 ? TripLoadType.all.name : index == 1 ? TripLoadType.am.name : TripLoadType.pm.name,
                            );
                          },
                          child: _tabWidget(
                            text,
                            isSelected,
                            context,
                            tabWidth[index],
                            isIconShow: index == 0 ? true : false,
                          ),
                        );
                      },
                    );
                  }),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTabContent(BuildContext context) {
    return Expanded(
      child: BlocBuilder<TripHistoryCubit, TripHistoryState>(
        bloc: context.read<TripHistoryCubit>(),
        builder: (context, state) {
          final direction = state.selectedIndex >= state.previousIndex ? 1.0 : -1.0;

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
                loader: state.loader,
                key: const ValueKey(0),
                isFromTripsScreen: false,
                screenFrom: 'trip_history',
                routesList: state.routesList,
                tripRoute: TripsHistoryDetailScreen.routeName,
              ),
              TripListWidget(
                loader: state.loader,
                key: const ValueKey(1),
                isFromTripsScreen: false,
                screenFrom: 'trip_history',
                routesList: state.routesList,
                tripRoute: TripsHistoryDetailScreen.routeName,
              ),
              TripListWidget(
                loader: state.loader,
                key: const ValueKey(2),
                isFromTripsScreen: false,
                screenFrom: 'trip_history',
                routesList: state.routesList,
                tripRoute: TripsHistoryDetailScreen.routeName,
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
    double width, {
    bool isIconShow = false,
  }) {
    return BlocBuilder<TripHistoryCubit, TripHistoryState>(
      builder: (context, state) {
        return Container(
          width: width,
          padding: EdgeInsets.symmetric(
            vertical: Constants.isTablet ? 5.ph : 7.ph,
          ),
          margin: EdgeInsets.only(right: 8.pw),
          decoration: BoxDecoration(
            color: isSelected ? ColorRes.primary2 : Colors.transparent,
            borderRadius: BorderRadius.circular(50.pw),
            border: Border.all(
              color: isSelected ? Colors.transparent : ColorRes.borderColor,
            ),
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                text ?? "",
                style: styleW400S14.copyWith(
                  color: isSelected ? ColorRes.white : ColorRes.black,
                  height: 0,
                ),
              ),

              if (isIconShow) 12.pw.spaceHorizontal,

              if (isIconShow)
                SvgAsset(
                  imagePath: AssetRes.calenderIcon,
                  color: isSelected ? Colors.white : null,
                ),
            ],
          ),
        );
      },
    );
  }
}
