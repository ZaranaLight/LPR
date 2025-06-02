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
            body: Column(
              children: [
                Container(
                  padding: EdgeInsets.only(
                    right: 24.pw,
                    left: 24.pw,
                    top: 10.ph,
                  ),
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
                      /// space
                      50.ph.spaceVertical,

                      /// App Bar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            context.l10n?.myTrips ?? "",
                            style: styleW700S24.copyWith(
                              color: ColorRes.black2,
                            ),
                          ),
                          InkWell(
                            onTap: () {},
                            borderRadius: BorderRadius.circular(5.pw),
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Stack(
                                children: [
                                  Stack(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 8.0,
                                        ),
                                        child: SvgAsset(
                                          imagePath: AssetRes.notificationIcon,
                                          width: 24.pw,
                                          height: 24.pw,
                                        ),
                                      ),
                                      Positioned(
                                        right: 0,
                                        top: 0,
                                        child: Container(
                                          width: 14.pw,
                                          height: 14.pw,
                                          decoration: BoxDecoration(
                                            color: ColorRes.red2,
                                            borderRadius: BorderRadius.circular(
                                              14.pw,
                                            ),
                                            border: Border.all(
                                              color: ColorRes.white,
                                              width: 1,
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              '6',
                                              style: styleW500S12.copyWith(
                                                fontSize: 10,
                                                color: ColorRes.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      /// space
                      12.pw.spaceVertical,

                      ///Tab bar container
                      _buildTabBarContainer(
                        context,
                        context.read<TripsCubit>(),
                      ),

                      ///Space
                      16.pw.spaceVertical,
                    ],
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
    final tabWidth =
        (MediaQuery.of(context).size.width -
            5.7 * Constants.horizontalPadding) /
        tabCount;
    return SizedBox(
      height: 32.pw,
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
          final direction =
          state.selectedIndex >= state.previousIndex ? 1.0 : -1.0;

          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, animation) {
              final offsetAnimation = Tween<Offset>(
                begin: Offset(direction, 0),
                end: Offset.zero,
              ).animate(animation);

              return SlideTransition(
                position: offsetAnimation,
                child: FadeTransition(
                  opacity: animation,
                  child: child,
                ),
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

  // Widget _buildTabContent(BuildContext context) {
  //   return Expanded(
  //     child: BlocBuilder<TripsCubit, TripsState>(
  //       builder: (context, state) {
  //         return AnimatedSwitcher(
  //           duration: const Duration(milliseconds: 300),
  //           switchInCurve: Curves.easeInOut,
  //           reverseDuration: const Duration(milliseconds: 300),
  //
  //           transitionBuilder: (child, animation) {
  //             return FadeTransition(opacity: animation, child: child);
  //           },
  //           child: [
  //             TripListWidget(),
  //             TripListWidget(),
  //             TripListWidget(),
  //           ][state.selectedIndex],
  //         );
  //       },
  //     ),
  //   );
  // }

  Widget _tabWidget(String? text, bool isSelected, BuildContext context) {
    return BlocBuilder<TripsCubit, TripsState>(
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.symmetric(vertical: 7.pw, horizontal: 16.pw),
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
            ),
          ),
        );
      },
    );
  }
}
