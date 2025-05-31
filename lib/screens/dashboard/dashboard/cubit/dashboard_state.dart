part of 'dashboard_cubit.dart';

class DashboardState extends Equatable {
  DashboardState({
    this.tabIndex = 0,
  });

  final int tabIndex;
  final List<GlobalKey<NavigatorState>> homeNavigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  DashboardState copyWith({
    int? tabIndex,
  }) {
    return DashboardState(
      tabIndex: tabIndex ?? this.tabIndex,
    );
  }

  @override
  List<Object?> get props => [
    tabIndex,
  ];
}
