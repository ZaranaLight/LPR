import 'package:lpr_driver/lpr_driver.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const routeName = "dashboard";

  static Widget builder(BuildContext context) {
    return BlocProvider<DashboardCubit>(
      create: (c) => DashboardCubit(),
      child: const DashboardScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) {
        return Scaffold(
          bottomNavigationBar: EmptyLoader(
            loading: GlobalData.isLoading,
            child: _BottomBar(),
          ),
          body: AnimatedSwitcher(
            duration: 200.milliseconds,
            transitionBuilder: (child, animation) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.5, 0.0),
                  end: Offset.zero,
                ).animate(animation),
                child: FadeTransition(opacity: animation, child: child),
              );
            },
            child: Builder(
              key: ValueKey<int>(state.tabIndex),
              builder: (context) {
                if (state.tabIndex == 0) {
                  return TripsScreen.builder(context);
                } else if (state.tabIndex == 1) {
                  return ScheduleScreen.builder(context);
                } else if (state.tabIndex == 2) {
                  return TripHistoryScreen.builder(context);
                }
                return SettingsScreen.builder(context);
              },
            ),
          ),
        );
      },
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 5.ph),
      decoration: BoxDecoration(
        color: ColorRes.black6,
        boxShadow: [
          BoxShadow(
            color: ColorRes.black.withValues(alpha: 0.08),
            blurRadius: 30,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: SafeArea(
        child: Row(
          children: [
            _SingleItem(
              index: 0,
              name: context.l10n?.trips ?? "",
              activeIcon: AssetRes.tripActiveIcon,
              inactiveIcon: AssetRes.tripInActiveIcon,
            ),
            _SingleItem(
              index: 1,
              name: context.l10n?.schedule ?? "",
              activeIcon: AssetRes.calenderActiveTickIcon,
              inactiveIcon: AssetRes.calenderInActiveTickIcon,
            ),
            _SingleItem(
              index: 2,
              name: context.l10n?.history ?? "",
              activeIcon: AssetRes.historyActiveIcon,
              inactiveIcon: AssetRes.historyInActiveIcon,
            ),
            _SingleItem(
              index: 3,
              name: context.l10n?.settings ?? "",
              activeIcon: AssetRes.settingsActiveIcon,
              inactiveIcon: AssetRes.settingsInActiveIcon,
            ),
          ],
        ),
      ),
    );
  }
}

class _SingleItem extends StatelessWidget {
  const _SingleItem({
    required this.index,
    required this.name,
    required this.activeIcon,
    required this.inactiveIcon,
  });

  final int index;
  final String name;
  final String activeIcon;
  final String inactiveIcon;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {
          final bool isSelected = state.tabIndex == index;
          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                if(!GlobalData.isLoading) {
                  context.read<DashboardCubit>().onTabChanged(index);
                }
              },
              borderRadius: BorderRadius.circular(5),
              child: AnimatedSwitcher(
                duration: 200.milliseconds,
                transitionBuilder: (child, animation) {
                  return ScaleTransition(
                    scale: Tween<double>(begin: 0.8, end: 1).animate(animation),
                    child: child,
                  );
                },
                child: Column(
                  key: ValueKey<bool>(isSelected),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// Space
                    12.ph.spaceVertical,

                    /// Icon
                    SvgAsset(
                      imagePath: isSelected ? activeIcon : inactiveIcon,
                      width: Constants.isTablet?11.pw:Constants.horizontalPadding,

                    ),

                    /// Space
                    8.ph.spaceVertical,

                    /// Title
                    Text(
                      name,
                      style: isSelected
                          ? styleW600S12.copyWith(color: ColorRes.primary)
                          : styleW400S12.copyWith(color: ColorRes.greyShade5),
                    ),

                    /// Space
                    12.ph.spaceVertical,
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
