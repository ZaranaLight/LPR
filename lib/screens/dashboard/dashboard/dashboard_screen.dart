import 'package:lpr_driver/lpr_driver.dart' hide ScheduleScreen;
import 'package:lpr_driver/screens/dashboard/dashboard/cubit/dashboard_cubit.dart';
import 'package:lpr_driver/screens/dashboard/schedule/schedule_screen.dart';
import 'package:lpr_driver/screens/dashboard/settings/settings_screen.dart';
import 'package:lpr_driver/screens/dashboard/trips/trips_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const routeName = "employee/dashboard";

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
          bottomNavigationBar: _BottomBar(),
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
                  return HistoryScreen.builder(context);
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
      padding: EdgeInsets.only(
        left: Constants.horizontalPadding,
        right: Constants.horizontalPadding,
        top: 5.ph,
      ),
      color: ColorRes.white,
      child: SafeArea(
        child: Container(
          margin: EdgeInsets.only(bottom: 5.ph),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(500),
            color: ColorRes.black,
            boxShadow: [
              BoxShadow(
                color: ColorRes.gray.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(2, 0),
              ),
            ],
          ),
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
              onTap: () => context.read<DashboardCubit>().onTabChanged(index),
              borderRadius: BorderRadius.circular(500),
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
                    14.ph.spaceVertical,

                    /// Icon
                    SvgAsset(
                      imagePath: isSelected ? activeIcon : inactiveIcon,
                      height: 20,
                    ),

                    /// Space
                    8.ph.spaceVertical,

                    /// Title
                    Text(
                      name,
                      style: styleW400S12.copyWith(
                        color: isSelected
                            ? ColorRes.primary
                            : ColorRes.greyShade2,
                      ),
                    ),

                    /// Space
                    14.ph.spaceVertical,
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
