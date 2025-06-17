import 'package:lpr_driver/lpr_driver.dart';

part 'trip_detail_state.dart';

class TripDetailCubit extends Cubit<TripDetailState> {
  TripDetailCubit(bool isScheduleScreen) : super(TripDetailState()) {
    refresh(state.copyWith(isScheduleScreen: isScheduleScreen));
    addAllMarkers();
    setupInitialCamera();
  }

  GoogleNavigationViewController? _navigationViewController;

  void refresh(TripDetailState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void changeTab(int index) {
    refresh(state.copyWith(selectedIndex: index));
  }


  final List<MarkerData> _markerDataList = [
    MarkerData(
      id: 'marker1',
      position: LatLng(latitude: 21.2215, longitude: 72.9022),
      title: 'Start Location',
      snippet: 'City by the Bay',
    ),
    MarkerData(
      id: 'marker2',
      position: LatLng(latitude: 21.2099, longitude: 72.8795),
      title: 'Punagam',
      snippet: 'Punagam',
    ),
    MarkerData(
      id: 'marker3',
      position: LatLng(latitude: 21.2100, longitude: 72.8720),
      title: 'Varachha',
      snippet: 'Varachha',
    ),
    MarkerData(
      id: 'marker4',
      position: LatLng(latitude: 21.2364, longitude: 72.8641),
      title: 'Katargam',
      snippet: 'Katargam',
    ),
  ];

  void onViewCreated(GoogleNavigationViewController controller) {
    _navigationViewController = controller;
    addAllMarkers();
    setupInitialCamera();
    refresh(state.copyWith(markers: _markerDataList));
  }

  Future<void> addAllMarkers() async {
    if (_navigationViewController == null) return;

    try {
      for (var marker in _markerDataList) {
        await _navigationViewController?.addMarkers([
          MarkerOptions(
            position: marker.position,
            rotation: 2.0,
            infoWindow: InfoWindow(
              title: marker.title,
              snippet: marker.snippet,
            ),
            draggable: true,
            visible: true,
            zIndex: 10.0,
          ),
        ]);
        print('trip detail Added ${_markerDataList.length} markers to the map');
      }
    } catch (e) {
      print('Error adding markers: $e');
    }
  }

  void setupInitialCamera() async {
    if (_navigationViewController == null || _markerDataList.isEmpty) return;

    try {
      await _navigationViewController!.moveCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            zoom: 15.5,
            target: _markerDataList.first.position,
            tilt: 45.0,
            bearing: 0.0,
          ),
        ),
      );
    } catch (e) {
      print('Error setting camera position: $e');
    }
  }

  void _clearListeners() {
    GoogleMapsNavigator.cleanup();
    _navigationViewController?.clear();
  }

  @override
  Future<void> close() {
    _clearListeners();
    return super.close();
  }
}
