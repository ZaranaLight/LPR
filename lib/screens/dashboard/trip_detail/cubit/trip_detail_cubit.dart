import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/trip_detail/marker_screen.dart';

part 'trip_detail_state.dart';

class TripDetailCubit extends Cubit<TripDetailState> {
  TripDetailCubit(bool isScheduleScreen) : super(TripDetailState()) {
    loadMarkers();
    refresh(state.copyWith(isScheduleScreen: isScheduleScreen));
  }

  void loadMarkers() {
    final markers = [];
  }

  void refresh(TripDetailState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void changeTab(int index) {
    refresh(state.copyWith(selectedIndex: index));
  }

  ///================ MAP Route ====================
  GoogleNavigationViewController? _navigationViewController;

  //
  // final List<MarkerData> _markerDataList = [
  //   MarkerData(
  //     id: 'marker1',
  //     position: LatLng(latitude: 21.2215, longitude: 72.9022),
  //     title: 'Start Location',
  //     snippet: 'City by the Bay',
  //   ),
  //   MarkerData(
  //     id: 'marker2',
  //     position: LatLng(latitude: 21.2099, longitude: 72.8795),
  //     title: 'Punagam',
  //     snippet: 'Punagam',
  //   ),
  //   MarkerData(
  //     id: 'marker3',
  //     position: LatLng(latitude: 21.2100, longitude: 72.8720),
  //     title: 'Varachha',
  //     snippet: 'Varachha',
  //   ),
  //   MarkerData(
  //     id: 'marker4',
  //     position: LatLng(latitude: 21.2364, longitude: 72.8641),
  //     title: 'Katargam',
  //     snippet: 'Katargam',
  //   ),
  // ];

  void onViewCreated(GoogleNavigationViewController controller) {
    refresh(state.copyWith());
    _addAllMarkers();
    _setupInitialCamera();
  }

  void _addAllMarkers() async {
    if (_navigationViewController == null) return;

    try {
      for (var marker in state.markers) {
        await _navigationViewController?.addMarkers([
          MarkerOptions(
            position: marker.options.position,
            rotation: 2.0,
            infoWindow: InfoWindow(
              title: marker.markerId,
              snippet: marker.markerId,
            ),
            draggable: true,
            visible: true,
            zIndex: 10.0,
          ),
        ]);
      }
    } catch (e) {
      print('Error adding markers: $e');
    }
  }

  void _setupInitialCamera() async {
    if (_navigationViewController == null || state.markers.isEmpty) return;
    try {
      await _navigationViewController!.moveCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            zoom: 15.5,
            target: state.markers.first.options.position,
            tilt: 45.0,
            bearing: 0.0,
          ),
        ),
      );
    } catch (e) {
      showErrorMsg(e.toString());
    }
  }
}
