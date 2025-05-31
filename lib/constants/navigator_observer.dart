import 'package:lpr_driver/common/global_data.dart';
import 'package:lpr_driver/lpr_driver.dart';

class MyRouteObserver extends NavigatorObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    super.didPush(route, previousRoute);

    if (route.settings.name != null) {
      GlobalData.isBottomBarVisible =
          route.settings.name == '/dashboard' || route.settings.name == '/';
    }
    // _checkIfDashboardIsCovered(previousRoute);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    super.didPop(route, previousRoute);
    if (previousRoute?.settings.name != null) {
      GlobalData.isBottomBarVisible =
          route.settings.name == '/dashboard' || route.settings.name == '/';
    }
  }
}
