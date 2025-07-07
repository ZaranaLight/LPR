import 'package:lpr_driver/lpr_driver.dart';

part 'trip_detail_state.dart';

class TripDetailCubit extends Cubit<TripDetailState> {
  TripDetailCubit(TripDetailArgs? argsModel) : super(TripDetailState()) {
    if (argsModel != null) {
      refresh(
        state.copyWith(
          tripDetails: argsModel,
        ),
      );

      List<MarkerData> markerList = [];
      if(argsModel.routeData.timeframe == 'pm' && (argsModel.routeData.students ?? []).isNotEmpty) {
        markerList.add(MarkerData(
          id: argsModel.routeData.routeRecordId.toString(),
          title: '',
          position: LatLng(latitude: (argsModel.routeData.students ?? []).first.pickupLatitude ?? 0, longitude: (argsModel.routeData.students ?? []).first.pickupLongitude ?? 0),
          snippet: '',
        ));
      }
      int index = 0;
      for (var student in (argsModel.routeData.students ?? [])) {
        if(argsModel.routeData.timeframe == 'am') {
          markerList.add(MarkerData(
            id: student.studentId?.toString() ?? '$index',
            title: student.pickupAddress ?? '',
            position: LatLng(latitude: student.pickupLatitude ?? 0, longitude: student.pickupLongitude ?? 0),
            snippet: student.pickupAddress ?? '',
          ));
        } else {
          markerList.add(MarkerData(
            id: student.studentId?.toString() ?? '$index',
            title: student.dropOffAddress ?? '',
            position: LatLng(latitude: student.dropOffLatitude ?? 0, longitude: student.dropOffLongitude ?? 0),
            snippet: student.dropOffAddress ?? '',
          ));
        }

        index++;
      }
      if(argsModel.routeData.timeframe == 'am' && (argsModel.routeData.students ?? []).isNotEmpty) {
        markerList.add(MarkerData(
          id: argsModel.routeData.routeRecordId.toString(),
          title: '',
          position: LatLng(latitude: (argsModel.routeData.students ?? []).last.dropOffLatitude ?? 0, longitude: (argsModel.routeData.students ?? []).last.dropOffLongitude ?? 0),
          snippet: '',
        ));
      }

      refresh(state.copyWith(
        markerDataList: markerList,
      ));
    }
    addAllMarkers();
    setupInitialCamera();
  }

  GoogleNavigationViewController? navigationViewController;

  void refresh(TripDetailState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  @override
  Future<void> close() async {
    navigationViewController?.clear();
    return super.close();
  }

  void onViewCreated(GoogleNavigationViewController controller) {
    navigationViewController = controller;
    controller.setMyLocationEnabled(true);
    addAllMarkers();
    setupInitialCamera();
  }

  void addAllMarkers() async {
    if (navigationViewController == null) return;

    try {
      for (MarkerData markerData in state.markerDataList) {
        await navigationViewController?.addMarkers([
          MarkerOptions(
            position: markerData.position,
            rotation: 2.0,
            infoWindow: InfoWindow(
              title: markerData.title,
              snippet: markerData.snippet,
            ),
            // Customize marker appearance
            consumeTapEvents: false,
            draggable: true,
            zIndex: 12.5,
            // Set to true if you want draggable markers
            flat: false,
            visible: true,
          ),
        ]);
      }
    } catch (e) {
      showErrorMsg(e.toString());
    }
  }

  void setupInitialCamera() async {
    if (navigationViewController == null || state.markerDataList.isEmpty) return;

    try {
      await navigationViewController?.moveCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            zoom: 15, // 👈 VERY CLOSE ZOOM
            target: state.markerDataList.first.position,
            tilt: 45.0, // optional: for a 3D effect
            bearing: 0.0,
          ),
        ),
      );
    } catch (e) {
      showErrorMsg(e.toString());
    }
  }

  Future<void> updateTripStatus(BuildContext context, {bool showLoader = true}) async {
    try {
      if (showLoader) {
        refresh(state.copyWith(loader: true));
      }

      final userLocation = await getCurrentLocation();

      final model = await MyTripsApi.updateTripStatus(
        status: 'STARTED',
        latitude: userLocation.latitude,
        longitude: userLocation.longitude,
        driverId: state.tripDetails?.routeData.driverId,
        timestamp: DateTime.now().toYyyyMmDdHhMmSsUtc,
        routeRecordId: state.tripDetails?.routeData.routeRecordId,
      );

      if(context.mounted) {
        if (model != null && (model.success ?? false)) {
          context.navigator.pushReplacementNamed(TripTrackingScreen.routeName, arguments: state.tripDetails);
        } else {
          showCustomToast(context.l10n?.somethingWentWrongPleaseTryAgain ?? '', error: true);
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    refresh(state.copyWith(loader: false));
  }
}
