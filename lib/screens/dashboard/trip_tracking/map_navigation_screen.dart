import 'package:lpr_driver/lpr_driver.dart';

class MapNavigationScreen extends StatefulWidget {
  // final List<MarkerData> markersList;
  // final int? routeId;
  final BuildContext parentContext;


  const MapNavigationScreen({
    super.key,
    required this.parentContext,
    // required this.markersList,
    // this.routeId,
  });

  @override
  State<MapNavigationScreen> createState() => _MapNavigationScreenState();
}

class _MapNavigationScreenState extends State<MapNavigationScreen> {


  @override
  Widget build(BuildContext context) {
    final context = widget.parentContext;
    return BlocBuilder<TripTrackingCubit, TripTrackingState>(
      bloc: context.read<TripTrackingCubit>(),
      builder: (context, state) => Scaffold(
        body: BlocSelector<TripTrackingCubit, TripTrackingState, bool>(
          selector: (state) => state.navigationSessionInitialized,
          builder: (context, state) => StackedLoader(
            loading: !state,
            child: GoogleMapsNavigationView(
              onViewCreated: context.read<TripTrackingCubit>().onViewCreated,
              initialNavigationUIEnabledPreference: NavigationUIEnabledPreference.disabled,
              initialCameraPosition: CameraPosition(
                zoom: 14,
                target: LatLng(
                  latitude: GlobalData.latitude,
                  longitude: GlobalData.longitude,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
