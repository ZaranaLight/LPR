import 'package:lpr_driver/lpr_driver.dart';

class TripListWidget extends StatelessWidget {
  const TripListWidget({
    super.key,
    required this.routesList,
    required this.loader,
    required this.isFromTripsScreen,
    required this.screenFrom,
    this.tripRoute = TripDetailScreen.routeName,
  });

  final bool loader;
  final bool isFromTripsScreen;
  final String screenFrom;
  final String tripRoute;
  final List<Routes> routesList;

  @override
  Widget build(BuildContext context) {
    return CustomListView(
      itemCount: routesList.length,
      emptyWidget: NoDataFoundScreen(),
      onRefresh: () => screenFrom == 'trips' ? context.read<TripsCubit>().refreshMyTripsApi() : screenFrom == 'schedule' ? context.read<ScheduleCubit>().refreshMyTripsApi() : context.read<TripHistoryCubit>().refreshMyTripsApi(),
      showEmptyWidget: routesList.isEmpty && !loader,
      padding: EdgeInsets.only(
        left: Constants.horizontalPadding,
        right: Constants.horizontalPadding,
        top: Constants.isTablet ? 5.pw : 8.pw,
        bottom: Constants.safeAreaPadding.bottom + 20.pw,
      ),
      itemBuilder: (ctx, ind) {
        final tripDetailArgs = TripDetailArgs(
          isTripScreen: isFromTripsScreen,
          routeData: routesList[ind],
        );
        return TripCell(
          routesItem: routesList[ind],
          onTap: () async {
            await checkLocationPermission(context);

            if(isFromTripsScreen && routesList[ind].tripStatus?.toLowerCase().toTripStatus() == TripStatus.active) {
              final result = await navigatorKey.currentState?.context.navigator.pushNamed(
                TripTrackingScreen.routeName,
                arguments: tripDetailArgs,
              );

              if (result == true && context.mounted) {
                /// refresh Data API
                context.read<TripsCubit>().getMyTripsAPI();
              }
            } else {
              final result = await navigatorKey.currentState?.context.navigator.pushNamed(
                tripRoute,
                arguments: tripDetailArgs,
              );

              if(isFromTripsScreen && result == true && context.mounted) {
                /// refresh Data API
                context.read<TripsCubit>().getMyTripsAPI();
              }
            }
          },
        );
      },
    );
  }
}
