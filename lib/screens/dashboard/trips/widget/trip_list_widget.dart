import 'package:lpr_driver/lpr_driver.dart';

class TripListWidget extends StatelessWidget {
  const TripListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomListView(
      itemCount: 20,
      padding: EdgeInsets.only(
        left: Constants.horizontalPadding,
        right: Constants.horizontalPadding,
        top: Constants.isTablet ? 5.pw : 8.pw,
        bottom: Constants.safeAreaPadding.bottom + 20.pw,
      ),
      itemBuilder: (ctx, ind) {
        return TripCell(
          status: ind == 0
              ? TripStatus.completed
              : ind % 2 == 0
              ? TripStatus.upcoming
              : TripStatus.active,
          onTap: () async {
            await checkLocationPermission(context);
            navigatorKey.currentState?.context.navigator.pushNamed(
              TripDetailScreen.routeName,
            );
          },
        );
      },
    );
  }
}
