import 'package:lpr_driver/lpr_driver.dart';

class FlipTripViewScreen extends StatefulWidget {

  const FlipTripViewScreen({super.key});

  @override
  State<FlipTripViewScreen> createState() => _FlipTripViewScreenState();
}

class _FlipTripViewScreenState extends State<FlipTripViewScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;


  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
  }

  // void _flip() {
  //   if (_isFront) {
  //     _controller.forward();
  //   } else {
  //     _controller.reverse();
  //   }
  //   _isFront = !_isFront;
  // }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripTrackingCubit, TripTrackingState>(
      builder: (context, state) {
        return Scaffold(
          body: Column(
            children: [
              // Padding(
              //   padding: EdgeInsets.symmetric(
              //     horizontal: Constants.horizontalPadding,
              //   ),
              //   child: Column(
              //     children: [
              //       /// space
              //       9.ph.spaceVertical,
              //
              //       Row(
              //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //         children: [
              //           Align(
              //             alignment: Alignment.topLeft,
              //             child: Container(
              //               decoration: BoxDecoration(
              //                 color: ColorRes.white,
              //                 borderRadius: BorderRadius.horizontal(
              //                   right: Radius.circular(30),
              //                 ),
              //                 boxShadow: [
              //                   BoxShadow(
              //                     color: Colors.black.withValues(alpha: 0.1),
              //                     // subtle shadow
              //                     offset: Offset(0, 4),
              //                     // horizontal, vertical
              //                     blurRadius: 10,
              //                     spreadRadius: 1,
              //                   ),
              //                 ],
              //               ),
              //               child: Material(
              //                 color: Colors.transparent,
              //                 child: Ink(
              //                   decoration: BoxDecoration(
              //                     borderRadius: BorderRadius.horizontal(
              //                       right: Radius.circular(30),
              //                     ),
              //                   ),
              //                   child: InkWell(
              //                     borderRadius: BorderRadius.horizontal(
              //                       right: Radius.circular(30),
              //                     ),
              //                     onTap: () {
              //                       context.navigator.pop();
              //                     },
              //                     child: Padding(
              //                       padding: EdgeInsets.only(
              //                         top: 8.ph,
              //                         right: 11.pw,
              //                         left: 8.pw,
              //                         bottom: 8.ph,
              //                       ),
              //                       child: SvgAsset(
              //                         imagePath: AssetRes.backIcon,
              //                       ),
              //                     ),
              //                   ),
              //                 ),
              //               ),
              //             ),
              //           ),
              //           Align(
              //             alignment: Alignment.topLeft,
              //             child: Container(
              //               decoration: BoxDecoration(
              //                 color: ColorRes.white,
              //                 borderRadius: BorderRadius.horizontal(
              //                   left: Radius.circular(30),
              //                 ),
              //                 boxShadow: [
              //                   BoxShadow(
              //                     color: Colors.black.withValues(alpha: 0.1),
              //                     // subtle shadow
              //                     offset: Offset(0, 4),
              //                     // horizontal, vertical
              //                     blurRadius: 10,
              //                     spreadRadius: 1,
              //                   ),
              //                 ],
              //               ),
              //               child: Material(
              //                 color: Colors.transparent,
              //                 child: Ink(
              //                   decoration: BoxDecoration(
              //                     borderRadius: BorderRadius.horizontal(
              //                       left: Radius.circular(30),
              //                     ),
              //                   ),
              //                   child: InkWell(
              //                     borderRadius: BorderRadius.horizontal(
              //                       left: Radius.circular(30),
              //                     ),
              //                     onTap: () {
              //                       _flip();
              //                       // context
              //                       //     .read<TripTrackingCubit>()
              //                       //     .pageFlipKey
              //                       //     .currentState
              //                       //     ?.flip();
              //                       // context
              //                       //     .read<TripTrackingCubit>()
              //                       //     .clickOnSwipeTap();
              //                     },
              //                     child: Padding(
              //                       padding: EdgeInsets.only(
              //                         top: 6.ph,
              //                         right: 6.pw,
              //                         left: 6.pw,
              //                         bottom: 6.ph,
              //                       ),
              //                       child: AssetsImg(
              //                         imagePath: AssetRes.swipeImg,
              //                         height: 17.pw,
              //                         color: ColorRes.black5,
              //                       ),
              //                     ),
              //                   ),
              //                 ),
              //               ),
              //             ),
              //           ),
              //         ],
              //       ),
              //
              //       /// space
              //       9.ph.spaceVertical,
              //     ],
              //   ),
              // ),
              Expanded(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    final angle = _controller.value * pi;
                    final isUnder = angle > pi / 2;

                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(angle),
                      child: isUnder ? _buildBack() : _buildFront(),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFront() {
    return TrackingScreen();
  }

  Widget _buildBack() {
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()..rotateY(pi),
      child: GoogleMapsNavigationView(
        onViewCreated: context
            .read<TripTrackingCubit>()
            .onNavigationViewCreated,
        initialNavigationUIEnabledPreference:
            NavigationUIEnabledPreference.disabled,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

// //====page.dart
// class TurnByTurnPage extends StatefulWidget {
//   const TurnByTurnPage({super.key});
//
//   @override
//   State<TurnByTurnPage> createState() => _TurnByTurnPageState();
// }
//
// class _TurnByTurnPageState extends State<TurnByTurnPage> {
//   bool _navigationRunning = false;
//   late final GoogleNavigationViewController _navigationViewController;
//   StreamSubscription<NavInfoEvent>? _navInfoSubscription;
//
//   NavInfo? _navInfo;
//
//   // ignore: use_setters_to_change_properties
//   Future<void> _onViewCreated(GoogleNavigationViewController controller) async {
//     _navigationViewController = controller;
//     setState(() {
//       _startNavigation();
//     });
//   }
//
//   Future<LatLng> getCurrentLocation() async {
//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied ||
//         permission == LocationPermission.deniedForever) {
//       permission = await Geolocator.requestPermission();
//     }
//
//     Position position = await Geolocator.getCurrentPosition(
//       locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
//     );
//
//     return LatLng(latitude: position.latitude, longitude: position.longitude);
//   }
//
//   Future<void> _startNavigation() async {
//     _showMessage('Starting navigation.');
//     if (!await GoogleMapsNavigator.areTermsAccepted()) {
//       await GoogleMapsNavigator.showTermsAndConditionsDialog(
//         'test_title',
//         'test_company_name',
//       );
//     }
//     final result = await Permission.location.request();
//
//     await GoogleMapsNavigator.initializeNavigationSession();
//     await _setupListeners();
//
//     final userLocation = await getCurrentLocation();
//
//     /// Simulate location.
//     await GoogleMapsNavigator.simulator.setUserLocation(userLocation);
//
//     final waypoints = [
//       NavigationWaypoint.withLatLngTarget(
//         title: 'Simada',
//         target: userLocation,
//       ),
//       NavigationWaypoint.withLatLngTarget(
//         title: 'Jakatnaka',
//         target: LatLng(latitude: 21.2084, longitude: 72.8758),
//       ),
//       NavigationWaypoint.withLatLngTarget(
//         title: 'Kamrej',
//         target: LatLng(latitude: 21.2515, longitude: 72.9996),
//       ),
//       NavigationWaypoint.withLatLngTarget(
//         title: 'Kathodra',
//         target: LatLng(latitude: 21.1954, longitude: 72.8669),
//       ),
//     ];
//
//     final Destinations msg = Destinations(
//       waypoints: waypoints,
//       displayOptions: NavigationDisplayOptions(
//         showDestinationMarkers: true,
//         showStopSigns: true,
//         showTrafficLights: true,
//       ),
//     );
//
//     final NavigationRouteStatus status =
//         await GoogleMapsNavigator.setDestinations(msg);
//
//     if (status == NavigationRouteStatus.statusOk) {
//       await GoogleMapsNavigator.startGuidance();
//       await GoogleMapsNavigator.simulator.simulateLocationsAlongExistingRoute();
//       await _navigationViewController.followMyLocation(
//         CameraPerspective.tilted,
//       );
//
//       _hideMessage();
//       setState(() {
//         _navigationRunning = true;
//       });
//     } else {
//       _showMessage('Starting navigation failed.');
//       setState(() {});
//     }
//   }
//
//   Future<void> _setupListeners() async {
//     // Clear old listeners to make sure we subscribe to each event only once.
//     _clearListeners();
//
//     // Initialize the Turn-by-turn nav info listener with max number of steps
//     // to preview.
//     _navInfoSubscription = GoogleMapsNavigator.setNavInfoListener(
//       _onNavInfoEvent,
//       numNextStepsToPreview: 100,
//     );
//   }
//
//   void _clearListeners() {
//     _navInfoSubscription?.cancel();
//     _navInfoSubscription = null;
//   }
//
//   void _onNavInfoEvent(NavInfoEvent event) {
//     if (!mounted) {
//       return;
//     }
//     setState(() {
//       _navInfo = event.navInfo;
//     });
//   }
//
//   Future<void> _stopNavigation() async {
//     _clearListeners();
//     _navInfo = null;
//     if (_navigationRunning) {
//       await GoogleMapsNavigator.cleanup();
//
//       setState(() {
//         _navigationRunning = false;
//       });
//     }
//   }
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     _startNavigation();
//   }
//
//   @override
//   void dispose() {
//     _clearListeners();
//     if (_navigationRunning) {
//       GoogleMapsNavigator.cleanup();
//     }
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) => SafeArea(
//     child: Column(
//       children: <Widget>[
//         Expanded(
//           child: GoogleMapsNavigationView(
//             onViewCreated: _onViewCreated,
//             initialNavigationUIEnabledPreference:
//                 NavigationUIEnabledPreference.automatic,
//           ),
//         ),
//         const SizedBox(height: 10),
//         Wrap(
//           alignment: WrapAlignment.center,
//           spacing: 10,
//           children: <Widget>[
//             ElevatedButton(
//               onPressed: _navigationRunning
//                   ? () => _stopNavigation()
//                   : () => _startNavigation(),
//               child: Text(
//                 _navigationRunning ? 'Stop navigation' : 'Start navigation',
//               ),
//             ),
//             ElevatedButton(
//               onPressed: _navigationRunning
//                   ? () async {
//                       await _navigationViewController
//                           .setNavigationHeaderEnabled(
//                             !(await _navigationViewController
//                                 .isNavigationHeaderEnabled()),
//                           );
//                       await _navigationViewController
//                           .setNavigationFooterEnabled(
//                             !(await _navigationViewController
//                                 .isNavigationFooterEnabled()),
//                           );
//                     }
//                   : null,
//               child: const Text('Toggle header/footer'),
//             ),
//           ],
//         ),
//         // if (_navInfo != null) _getNavInfoWidgets(context, _navInfo!),
//         // if (_navInfo != null)
//         //   ElevatedButton(
//         //     onPressed: () => _showSteps(context, _navInfo!),
//         //     child: const Text('Show all remaining steps'),
//         //   ),
//       ],
//     ),
//   );
//
//   void _showMessage(String message) {
//     _hideMessage();
//     // if (isOverlayVisible) {
//     //   showOverlaySnackBar(message);
//     // } else {
//     //   final SnackBar snackBar = SnackBar(content: Text(message));
//     //   ScaffoldMessenger.of(context).showSnackBar(snackBar);
//     // }
//   }
//
//   void _hideMessage() {
//     ScaffoldMessenger.of(context).removeCurrentSnackBar();
//   }
//
//   /// Builds a widget that displays information about the current navigation.
//   ///
//   /// Note: This method does not display all available navigation information.
//   /// Look at the [NavInfo] documentation for more information.
//   Widget _getNavInfoWidgets(BuildContext context, NavInfo navInfo) {
//     const TextStyle navInfoTextStyle = TextStyle(
//       fontSize: 12,
//       color: Colors.white,
//     );
//     return Container(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         children: <Widget>[
//           if (navInfo.navState == NavState.stopped)
//             const Text('Navigation stopped.'),
//           if (navInfo.currentStep != null) ...<Widget>[
//             _getNavInfoWidgetForStep(
//               context,
//               navInfo.currentStep!,
//               navInfo.distanceToCurrentStepMeters,
//             ),
//             const SizedBox(height: 5),
//             Card(
//               color: Colors.green.shade400,
//               child: Padding(
//                 padding: const EdgeInsets.all(5),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: <Widget>[
//                     Column(
//                       children: <Widget>[
//                         if (navInfo.timeToFinalDestinationSeconds != null &&
//                             navInfo.distanceToFinalDestinationMeters != null)
//                           Text(
//                             '${formatRemainingDuration(Duration(seconds: navInfo.timeToFinalDestinationSeconds!))} and ${formatRemainingDistance(navInfo.distanceToFinalDestinationMeters!)} to final destination.',
//                             style: navInfoTextStyle,
//                           ),
//                         const SizedBox(height: 5),
//                         if (navInfo.timeToCurrentStepSeconds != null)
//                           Text(
//                             '${formatRemainingDuration(Duration(seconds: navInfo.timeToCurrentStepSeconds!))} to current step.',
//                             style: navInfoTextStyle,
//                           ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ],
//       ),
//     );
//   }
//
//   /// Builds a card that displays information  about the given step.
//   ///
//   /// Note: This method does not display all available step information.
//   /// Look at the [NavInfo] documentation for more information.
//   Widget _getNavInfoWidgetForStep(
//     BuildContext context,
//     StepInfo stepInfo,
//     int? metersToStep,
//   ) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//     const TextStyle navInfoTextStyle = TextStyle(
//       fontSize: 12,
//       color: Colors.white,
//     );
//     return Card(
//       color: Colors.green.shade400,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 5),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: <Widget>[
//             Container(
//               padding: const EdgeInsets.all(10),
//               margin: const EdgeInsets.only(right: 10),
//               width: screenWidth / 4,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: <Widget>[
//                   RichText(
//                     text: TextSpan(
//                       style: navInfoTextStyle,
//                       children: <TextSpan>[
//                         const TextSpan(
//                           text: 'Maneuver\n',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         TextSpan(text: stepInfo.maneuver.name),
//                         if (metersToStep != null)
//                           TextSpan(
//                             text:
//                                 '\n\n${formatRemainingDistance(metersToStep)}',
//                             style: const TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.only(right: 10),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: <Widget>[
//                     Text(
//                       'Step #${stepInfo.stepNumber}',
//                       style: navInfoTextStyle,
//                     ),
//                     const SizedBox(height: 10),
//                     RichText(
//                       text: TextSpan(
//                         style: navInfoTextStyle,
//                         children: <TextSpan>[
//                           const TextSpan(
//                             text: 'Road: ',
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                           TextSpan(text: stepInfo.fullRoadName),
//                           const TextSpan(
//                             text: '\nInstructions: ',
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                           TextSpan(text: stepInfo.fullInstructions),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   void _showSteps(BuildContext context, NavInfo navInfo) {
//     Scaffold.of(context).showBottomSheet((BuildContext context) {
//       return Padding(
//         padding: const EdgeInsets.only(top: 15, left: 15, right: 15),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: <Widget>[
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: <Widget>[
//                 const Text('Steps', style: TextStyle(fontSize: 20)),
//                 ElevatedButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: const Text('Close'),
//                 ),
//               ],
//             ),
//             SizedBox(
//               height: 300,
//               child: Scrollbar(
//                 child: SingleChildScrollView(
//                   child: Column(
//                     children: <Widget>[
//                       if (navInfo.remainingSteps.isEmpty)
//                         const Text('No remaining steps'),
//                       for (final StepInfo step in navInfo.remainingSteps)
//                         _getNavInfoWidgetForStep(context, step, null),
//                       const SizedBox(height: 20),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       );
//     });
//   }
// }
