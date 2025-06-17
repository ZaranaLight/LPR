import 'package:lpr_driver/common/global_data.dart';
import 'package:lpr_driver/lpr_driver.dart';

// Copyright 2023 Google LLC
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     https://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

// ignore_for_file: public_member_api_docs

class MarkerScreen extends StatefulWidget {
  const MarkerScreen({super.key});

  @override
  _MarkerScreenState createState() =>
      _MarkerScreenState();
}

class _MarkerScreenState extends State<MarkerScreen> {
  GoogleNavigationViewController? _controller;

  // Your list of markers data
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

  void _onViewCreated(GoogleNavigationViewController controller) {
    _controller = controller;
    _addAllMarkers();
    _setupInitialCamera();
  }

  // Add all markers to the map
  void _addAllMarkers() async {
    if (_controller == null) return;

    try {
      for (MarkerData markerData in _markerDataList) {
        await _controller!.addMarkers([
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

      print('Added ${_markerDataList.length} markers to the map');
    } catch (e) {
      print('Error adding markers: $e');
    }
  }

  // Setup initial camera position
  void _setupInitialCamera() async {
    if (_controller == null || _markerDataList.isEmpty) return;

    try {
      await _controller!.moveCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            zoom: 12.5, // 👈 VERY CLOSE ZOOM
            target: _markerDataList.first.position,
            tilt: 45.0, // optional: for a 3D effect
            bearing: 0.0,
          ),
        ),
      );
    } catch (e) {
      print('Error setting camera position: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMapsNavigationView(
        onViewCreated: _onViewCreated,
        initialCameraPosition: CameraPosition(
          target: LatLng(
            latitude: GlobalData.latitude,
            longitude: GlobalData.longitude,
          ),
        ),
        initialNavigationUIEnabledPreference:
            NavigationUIEnabledPreference.disabled,
      ),
    );
  }
}

// Data class for marker information
class MarkerData {
  String id;
  LatLng position;
  String title;
  String snippet;

  MarkerData({
    required this.id,
    required this.position,
    required this.title,
    required this.snippet,
  });
}
