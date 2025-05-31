import 'package:lpr_driver/lpr_driver.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit( )
      : super(DashboardState());
  final GlobalKey<ScaffoldState> drawerKey = GlobalKey<ScaffoldState>();
  void refresh(DashboardState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void onTabChanged(int index) {
    refresh(state.copyWith(tabIndex: index));
  }

  void onDrawerTap() {
    drawerKey.currentState?.openDrawer();
  }
}