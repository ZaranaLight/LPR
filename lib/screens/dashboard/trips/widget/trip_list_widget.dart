import 'package:lpr_driver/lpr_driver.dart';

class TripListWidget extends StatelessWidget {
  const TripListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomListView(
      itemCount: 20,
      padding: EdgeInsets.only(
        left: 24.pw,
        right: 24.pw,
        top: 8.pw,
        bottom: Constants.safeAreaPadding.bottom + 20.pw,
      ),

      itemBuilder: (ctx, ind) {
        return TripCell(
          status: ind == 0
              ? TripStatus.completed
              : ind % 2 == 0
              ? TripStatus.upcoming
              : TripStatus.active,
          onTap: () {
            context.navigator.pushNamed(TripDetailScreen.routeName);
          },
        );
      },
    );
  }
}
