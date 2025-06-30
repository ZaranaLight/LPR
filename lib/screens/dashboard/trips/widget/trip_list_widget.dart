import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/trip_detail/model/trip_detail_args.dart';

class TripListWidget extends StatelessWidget {
  const TripListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripsCubit, TripsState>(
      builder: (context, state) {
        return CustomListView(
          itemCount: state.routesList.length,
          emptyWidget: NoDataFoundScreen(),
          onRefresh: () =>
              context.read<TripsCubit>().refreshMyTripsApi(context),
          showEmptyWidget: state.routesList.isEmpty,
          padding: EdgeInsets.only(
            left: Constants.horizontalPadding,
            right: Constants.horizontalPadding,
            top: Constants.isTablet ? 5.pw : 8.pw,
            bottom: Constants.safeAreaPadding.bottom + 20.pw,
          ),
          itemBuilder: (ctx, ind) {
            return TripCell(
              routesItem: state.routesList[ind],
              onTap: () async {

                await checkLocationPermission(context);
                navigatorKey.currentState?.context.navigator.pushNamed(
                  TripDetailScreen.routeName,
                  arguments: TripDetailArgs(
                    studentsList: state.routesList[ind].students ?? [],
                    timeFrame: state.timeframe,
                    isScheduleScreen: false,
                    isFinalDestinationSelected:
                        state.routesList[ind].timeframe == TripLoadType.am.name
                        ? false
                        : true,
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
