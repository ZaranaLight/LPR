import 'package:geolocator/geolocator.dart';
import 'package:lpr_driver/lpr_driver.dart';
import 'package:socket_io_client/socket_io_client.dart' as socket_io;
import 'package:lpr_driver/screens/dashboard/trip_tracking/model/no_show_timer_model.dart';

part 'trip_tracking_state.dart';

class TripTrackingCubit extends Cubit<TripTrackingState> {
  TripTrackingCubit(TripDetailArgs? argsModel) : super(TripTrackingState()) {
    if (argsModel == null) return;

    refresh(
      state.copyWith(
        tripDetails: argsModel,
        studentsList: argsModel.routeData.students,
      ),
    );

    getStudentStops(updateMarkers: false).then((value) => addMarkersToList());
    startSocketConnection();
  }

  socket_io.Socket? socket;
  StreamSubscription<Position>? positionStream;
  final ScrollController scrollController = ScrollController();

  // final pageFlipKey = GlobalKey<PageFlipBuilderState>();
  List<NoShowTimerModel> timerList = [];
  GoogleNavigationViewController? navigationViewController;
  StreamSubscription<RemainingTimeOrDistanceChangedEvent>? _remainingTimeOrDistanceChangedSubscription;

  @override
  Future<void> close() {
    try {
      navigationViewController?.clear();
      GoogleMapsNavigator.isInitialized().then((value) {
        GoogleMapsNavigator.cleanup();
      });
      _remainingTimeOrDistanceChangedSubscription?.cancel();
      socket?.close();
    } catch (e) {
      debugPrint(e.toString());
    }

    for (var model in timerList) {
      model.timer?.cancel();
    }

    socket?.dispose();
    positionStream?.cancel();
    return super.close();
  }

  void refresh(TripTrackingState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  Future<void> addMarkersToList() async {
    final argsModel = state.tripDetails;

    List<MarkerData> markerList = [];

    if (argsModel?.routeData.timeframe == 'am') {
      if ((state.nextStopName ==
          state.tripDetails?.routeData.students?.first.studentName)) {
        final userLocation = await getCurrentLocation();

        markerList.add(
          MarkerData(
            title: 'Start Location',
            position: LatLng(
              latitude: userLocation.latitude,
              longitude: userLocation.longitude,
            ),
            snippet: '',
          ),
        );
      }
    }

    if (argsModel?.routeData.timeframe == 'pm' && (argsModel?.routeData.students ?? []).isNotEmpty && (state.stopsList.indexWhere((stop) => stop.stopType == 'Dropoff' && stop.stopStatus == 'Finished') == -1)) {
      markerList.add(
        MarkerData(
          title: '',
          position: LatLng(
            latitude: (argsModel?.routeData.students ?? []).first.pickupLatitude ?? 0,
            longitude: (argsModel?.routeData.students ?? []).first.pickupLongitude ?? 0,
          ),
          snippet: '',
        ),
      );
    }
    int index = 0;
    for (Student student in (argsModel?.routeData.students ?? [])) {
      if (argsModel?.routeData.timeframe == 'am') {
        if (student.studentName == state.nextStopName) {
          markerList.add(
            MarkerData(
              title: student.pickupAddress ?? '',
              position: LatLng(
                latitude: student.pickupLatitude ?? 0,
                longitude: student.pickupLongitude ?? 0,
              ),
              snippet: student.pickupAddress ?? '',
            ),
          );
        }
      } else {
        if (student.studentName == state.nextStopName || (index == (argsModel?.routeData.students ?? []).length - 1)) {
          markerList.add(
            MarkerData(
              title: student.dropOffAddress ?? '',
              position: LatLng(
                latitude: student.dropOffLatitude ?? 0,
                longitude: student.dropOffLongitude ?? 0,
              ),
              snippet: student.dropOffAddress ?? '',
            ),
          );
        }
      }

      index++;
    }
    if (argsModel?.routeData.timeframe == 'am' && (argsModel?.routeData.students ?? []).isNotEmpty) {
      markerList.add(
        MarkerData(
          title: '',
          position: LatLng(
            latitude: (argsModel?.routeData.students ?? []).last.dropOffLatitude ?? 0,
            longitude: (argsModel?.routeData.students ?? []).last.dropOffLongitude ?? 0,
          ),
          snippet: '',
        ),
      );
    }

    refresh(state.copyWith(markerDataList: markerList));

    startNavigation();
  }

  // Add all markers to the map
  Future<void> addCustomMarkers(List<NavigationWaypoint> waypoints) async {
    try {
      for (int i = 0; i < waypoints.length; i++) {
        final waypoint = waypoints[i];

        // You can add custom markers here if the default ones aren't sufficient
        // Note: This depends on the specific API methods available in your version
        // Check the package documentation for marker customization options

        await navigationViewController?.addMarkers([
          MarkerOptions(
            zIndex: i + 1,
            position: waypoint.target!,
            infoWindow: InfoWindow(
              title: waypoint.title,
              snippet: 'Lat: ${waypoint.target!.latitude.toStringAsFixed(4)}, Lng: ${waypoint.target!.longitude.toStringAsFixed(4)}',
            ),
          ),
        ]);
      }
    } catch (e) {
      // Handle marker addition errors
      showErrorMsg(e.toString());
    }
  }

  List<NavigationWaypoint> getWayPoints() {
    final waypoints = <NavigationWaypoint>[];

    for (var markerData in state.markerDataList) {
      waypoints.add(
        NavigationWaypoint.withLatLngTarget(
          title: markerData.title,
          target: markerData.position,
        ),
      );
    }

    return waypoints;
  }

  Future<void> startNavigation() async {
    refresh(state.copyWith(navigationSessionInitialized: false));

    try {
      final termsAccepted = await GoogleMapsNavigator.areTermsAccepted();
      if (!termsAccepted) {
        await GoogleMapsNavigator.showTermsAndConditionsDialog(
          'Impotent Note!',
          'LPR Driver',
        );
      }

      await GoogleMapsNavigator.initializeNavigationSession();
      final userLocation = await getCurrentLocation();

      /// Simulate current location (optional for debug)
      await GoogleMapsNavigator.simulator.setUserLocation(userLocation);

      final waypoints = getWayPoints();

      final destinations = Destinations(
        routingOptions: RoutingOptions(
          routingStrategy: NavigationRoutingStrategy.defaultBest,
          targetDistanceMeters: [
            100,
            100,
            100,
          ], // Distance threshold for each waypoint
        ),
        waypoints: waypoints,
        displayOptions: NavigationDisplayOptions(
          showDestinationMarkers: true,
          showStopSigns: true,
          showTrafficLights: true,
        ),
      );

      final status = await GoogleMapsNavigator.setDestinations(destinations);

      if (status == NavigationRouteStatus.statusOk) {
        await GoogleMapsNavigator.startGuidance();

        // Add custom markers if needed (optional)
        await addCustomMarkers(waypoints);

        // await GoogleMapsNavigator.simulator.simulateLocationsAlongExistingRoute();
        await navigationViewController?.followMyLocation(
          CameraPerspective.tilted,
        );
        // Set appropriate zoom level to show markers
      } else {
        showErrorMsg("Failed to start navigation: Route Status is not OK.");
      }
    } catch (exception, stack) {
      showCatchToast(exception.toString(), exception, stack);
    }

    refresh(state.copyWith(navigationSessionInitialized: true));
  }

  Future<void> onViewCreated(GoogleNavigationViewController controller) async {
    navigationViewController ??= controller;
    controller.setMyLocationEnabled(true);
    _remainingTimeOrDistanceChangedSubscription = GoogleMapsNavigator.setOnRemainingTimeOrDistanceChangedListener((data) {
      refresh(
        state.copyWith(
          nextStopRemainingTime: data.remainingTime,
          nextStopRemainingDistance: data.remainingDistance,
        ),
      );
    });
  }

  void startSocketConnection() {
    socket = socket_io.io(
      EndPoints.driverWebSocket,
      socket_io.OptionBuilder().setTransports(['websocket']).enableAutoConnect().build(),
    );

    setupListeners();
  }

  void setupListeners() {
    socket?.on('authenticated', (data) {
      print('authenticated'.toUpperCase());
      print('||||||||||||||||||||||||');

      startUpdatePositionStream();
    });
    socket?.on('unauthorized', (data) {
      print('unauthorized'.toUpperCase());
      print('||||||||||||||||||||||||');

      socket?.dispose();
      positionStream?.cancel();

      startSocketConnection();
    });
    socket?.on('received', (data) {
      print('received'.toUpperCase());
      print('||||||||||||||||||||||||');
      print("aaaaa => ${data.toString()}");
    });
    socket?.on('error', (data) {
      print('error'.toUpperCase());
      print('||||||||||||||||||||||||');
      print("aaaaaERROR => ${data.toString()}");
    });
    socket?.on('student:noshow.approved', (data) {
      print('student:noshow.approved'.toUpperCase());
      print('||||||||||||||||||||||||');

      getStudentStops();
    });
  }

  void startUpdatePositionStream() {
    final LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 100,
    );

    positionStream = Geolocator.getPositionStream(locationSettings: locationSettings).listen((Position? position) {
      if(position != null) {
        socket?.emit('message', {
          "authToken": PrefService.getString(PrefKeys.tokens),
          "type": "update",
          "subType": "location.update",
          "data": {
            "route_record_id": state.tripDetails?.routeData.routeRecordId,
            "latitude": position.latitude,
            "longitude": position.longitude,
            "eta_time_minutes": state.nextStopRemainingTime/60,
            "remaining_distance_yards": state.nextStopRemainingDistance * 1.09361,
            "timestamp": DateTime.now().toYyyyMmDdHhMmSsUtc,
          },
        });

        print('::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        print({
          "authToken": PrefService.getString(PrefKeys.tokens),
          "type": "update",
          "subType": "location.update",
          "data": {
            "route_record_id": state.tripDetails?.routeData.routeRecordId,
            "latitude": position.latitude,
            "longitude": position.longitude,
            "eta_time_minutes": state.nextStopRemainingTime/60,
            "remaining_distance_yards": state.nextStopRemainingDistance * 1.09361,
            "timestamp": DateTime.now().toYyyyMmDdHhMmSsUtc,
          },
        });
      }
    });
  }

  Future<void> updateMapMarkers() async {
    await navigationViewController?.clear();
    if(await GoogleMapsNavigator.isInitialized()) {
      await GoogleMapsNavigator.cleanup();
    }
    await _remainingTimeOrDistanceChangedSubscription?.cancel();

    await addMarkersToList();
  }

  Future<void> getStudentStops({bool showLoader = true, bool updateMarkers = true}) async {
    if (!state.loader) {
      try {
        if (showLoader) {
          refresh(state.copyWith(loader: true));
        }

        final routeRecordId = state.tripDetails?.routeData.routeRecordId;

        final model = await MyTripsApi.getTripStops(
          routeRecordId: routeRecordId,
        );

        if (model != null) {
          refresh(state.copyWith(stopsList: model.data?.stops));

          if(updateMarkers) {
            await updateMapMarkers();
          }
        }
      } catch (e, stack) {
        showCatchToast(e.toString(), e, stack);
      }
      refresh(state.copyWith(loader: false));
    }
  }

  Future<void> updateTripStatus(BuildContext context, {bool showLoader = true}) async {
    try {
      if (showLoader) {
        refresh(state.copyWith(loader: true));
      }

      context.navigator.pop();

      final userLocation = await getCurrentLocation();

      final model = await MyTripsApi.updateTripStatus(
        status: 'COMPLETED',
        latitude: userLocation.latitude,
        longitude: userLocation.longitude,
        timestamp: DateTime.now().toYyyyMmDdHhMmSsUtc,
        routeRecordId: state.tripDetails?.routeData.routeRecordId,
      );

      if(context.mounted) {
        if (model != null && (model.success ?? false)) {
          await close();

          if(!context.mounted) return;
          context.navigator.pushReplacementNamed(DashboardScreen.routeName);
        } else {
          showCustomToast(context.l10n?.somethingWentWrongPleaseTryAgain ?? '', error: true);
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    refresh(state.copyWith(loader: false));
  }

  Future<void> updateStatus(
    BuildContext context,
    int index,
    String newStatus,
    String? timeframe,
    int? studentId,
    int remainingSeconds,
    int? stopId, {
    bool showLoader = true,
  }) async {
    try {
      if (showLoader) {
        refresh(state.copyWith(loader: true));
      }

      if(newStatus == 'DROP_OFF_DONE') {
        bool isAllPicked = state.stopsList.any((stop) => stop.stopType == 'Pickup' && (stop.studentsList?.any((student) => student.studentTripStatusId == 1) ?? false));
        if (!isAllPicked) {
          showCustomTripToast(
            success: false,
            isSVGIcon: true,
            textStyle: styleW400S16,
            icon: AssetRes.redSquareExclamation,
            msg: context.l10n?.allStudentsShouldBePickedUpFirst ?? '',
          );
          return;
        }
      }

      double studentLatitude = (timeframe == "am" ? state.studentsList[index].pickupLatitude : state.studentsList[index].dropOffLatitude) ?? 0;
      double studentLongitude = (timeframe == "am" ? state.studentsList[index].dropOffLatitude : state.studentsList[index].dropOffLongitude) ?? 0;

      final userLocation = await getCurrentLocation();
      double nextStopDistance = Geolocator.distanceBetween(
        userLocation.latitude,
        userLocation.longitude,
        studentLatitude,
        studentLongitude,
      );

      if (context.mounted) {
        if (remainingSeconds > 0 && newStatus == 'NO_SHOW_REQUEST') {
          showCustomTripToast(
            success: false,
            isSVGIcon: true,
            textStyle: styleW400S16,
            icon: AssetRes.redSquareExclamation,
            msg: context.l10n?.youShouldWaitForMoreMinutesBeforePick ?? '',
          );
        }
        else if (nextStopDistance > 2 || (studentLatitude == 0 || studentLongitude == 0)) {
          showCustomTripToast(
            success: false,
            isSVGIcon: true,
            textStyle: styleW400S16,
            icon: AssetRes.redSquareExclamation,
            msg: context.l10n?.youMustBeInGeofenceRadius ?? '',
          );
        }
        else {
          if (newStatus == 'Waiting') {
            List<Stop> stopsList = state.stopsList ?? [];

            int currentStopIndex = stopsList.indexWhere((stop) => stop.stopId == stopId);

            if (currentStopIndex != -1) {
              int currentStopStudentIndex = (stopsList[currentStopIndex].studentsList ?? []).indexWhere((student) => student.studentId == studentId);

              if (currentStopStudentIndex != -1) {
                // 5 is the ID for 'Waiting' status
                stopsList[currentStopIndex].studentsList?[currentStopStudentIndex].studentTripStatusId = 5;
              }
            }
            Map<String, dynamic>? jsonRouteData = state.tripDetails?.routeData.toJson();

            jsonRouteData?['stops'] = stopsList.map((v) => v.toJson()).toList();

            List<Map<String, dynamic>> jsonStudentsData = state.studentsList.map((v) => v.toJson()).toList();

            List<Student> studentsDataList = [];
            for (var v in jsonStudentsData) {
              studentsDataList.add(Student.fromJson(v));
            }

            Routes tripRoute = Routes.fromJson(jsonRouteData!);

            TripDetailArgs tripDetails = TripDetailArgs(
              routeData: tripRoute,
              isTripScreen: state.tripDetails!.isTripScreen,
            );

            refresh(
              state.copyWith(
                tripDetails: tripDetails,
                studentsList: studentsDataList,
              ),
            );

            startCountdown(index);
          } else {
            final model = await MyTripsApi.updateTripStudentStatus(
              routeRecordId: state.tripDetails?.routeData.routeRecordId,
              stopId: stopId,
              studentId: studentId,
              status: newStatus,
              latitude: userLocation.latitude,
              longitude: userLocation.longitude,
              timestamp: DateTime.now().toYyyyMmDdHhMmSsUtc,
            );

            if (model != null && (model.success ?? false)) {
              refresh(state.copyWith(loader: false));
              await getStudentStops();
            }
            if (newStatus == 'NO_SHOW_REQUEST' && context.mounted) {
              showCustomTripToast(
                success: true,
                isSVGIcon: false,
                textStyle: styleW500S16,
                icon: AssetRes.phoneImg,
                msg: context.l10n?.callTheDispatchTeamForNoShow ?? '',
              );
            }
          }
        }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    refresh(state.copyWith(loader: false));
  }

  void startCountdown(int index) {
    cancelCountdown(index);

    final timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final remaining =
          (PrefService.getInt(PrefKeys.amStopWaitingTime) * 60) - timer.tick;
      if (remaining <= 0) {
        cancelCountdown(index);
      }
      print("Remaining Second ===> $remaining");

      final updatedList = List<Student>.from(state.studentsList)
        ..[index] = state.studentsList[index].copyWith(
          remainingSeconds: remaining,
        );
      refresh(state.copyWith(studentsList: List.from([...updatedList])));
    });

    timerList.add(
      NoShowTimerModel(
        studentId: state.studentsList[index].studentId,
        timer: timer,
      ),
    );

    refresh(
      state.copyWith(
        studentsList: List.from(
          [...state.studentsList]
            ..[index] = state.studentsList[index].copyWith(
              remainingSeconds:
                  PrefService.getInt(PrefKeys.amStopWaitingTime) * 60,
            ),
        ),
      ),
    );
  }

  /*
  * void startCountdown(int index) {
    cancelCountdown(index);
    timers[index] = Timer.periodic(Duration(seconds: 1), (timer) {
      final student = state.studentsList[index];
      final remaining = student.remainingSeconds;

      print('===========================================================================================================================');
      print(student.remainingSeconds);
      print('===========================================================================================================================');
      if (remaining! <= 1) {
        timer.cancel();
        // timers.remove(index);
        state.studentsList[index].remainingSeconds = 0;
      } else {
        state.studentsList[index].remainingSeconds = remaining - 1;
      }
      refresh(state.copyWith(studentsList: state.studentsList));
    });
  }*/

  void cancelCountdown(int index) {
    final studentId = state.studentsList[index].studentId;
    for (int index = 0; index < timerList.length; index++) {
      if (timerList[index].studentId == studentId) {
        timerList[index].timer?.cancel();
      }
    }
    timerList.removeWhere((e) => e.studentId == studentId);
  }

  String formatSeconds(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  void onPageChanged() {
    refresh(state.copyWith(pageIndex: state.pageIndex == 0 ? 1 : 0));
  }
}
