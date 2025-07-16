import 'package:geolocator/geolocator.dart';
import 'package:lpr_driver/lpr_driver.dart';
import 'package:socket_io_client/socket_io_client.dart' as socket_io;
import 'package:lpr_driver/screens/dashboard/trip_tracking/model/no_show_timer_model.dart';

part 'trip_tracking_state.dart';

class TripTrackingCubit extends Cubit<TripTrackingState> {
  TripTrackingCubit(TripDetailArgs? argsModel) : super(TripTrackingState()) {
    if (argsModel != null) {
      refresh(
        state.copyWith(
          tripDetails: argsModel,
          studentsList: argsModel.routeData.students,
        ),
      );

      List<MarkerData> markerList = [];
      if (argsModel.routeData.timeframe == 'pm' &&
          (argsModel.routeData.students ?? []).isNotEmpty) {
        markerList.add(
          MarkerData(
            id: argsModel.routeData.routeRecordId.toString(),
            title: '',
            position: LatLng(
              latitude:
                  (argsModel.routeData.students ?? []).first.pickupLatitude ??
                  0,
              longitude:
                  (argsModel.routeData.students ?? []).first.pickupLongitude ??
                  0,
            ),
            snippet: '',
          ),
        );
      }
      int index = 0;
      for (var student in (argsModel.routeData.students ?? [])) {
        if (argsModel.routeData.timeframe == 'am') {
          markerList.add(
            MarkerData(
              id: student.studentId?.toString() ?? '$index',
              title: student.pickupAddress ?? '',
              position: LatLng(
                latitude: student.pickupLatitude ?? 0,
                longitude: student.pickupLongitude ?? 0,
              ),
              snippet: student.pickupAddress ?? '',
            ),
          );
        } else {
          markerList.add(
            MarkerData(
              id: student.studentId?.toString() ?? '$index',
              title: student.dropOffAddress ?? '',
              position: LatLng(
                latitude: student.dropOffLatitude ?? 0,
                longitude: student.dropOffLongitude ?? 0,
              ),
              snippet: student.dropOffAddress ?? '',
            ),
          );
        }

        index++;
      }
      if (argsModel.routeData.timeframe == 'am' &&
          (argsModel.routeData.students ?? []).isNotEmpty) {
        markerList.add(
          MarkerData(
            id: argsModel.routeData.routeRecordId.toString(),
            title: '',
            position: LatLng(
              latitude:
                  (argsModel.routeData.students ?? []).last.dropOffLatitude ??
                  0,
              longitude:
                  (argsModel.routeData.students ?? []).last.dropOffLongitude ??
                  0,
            ),
            snippet: '',
          ),
        );
      }

      refresh(state.copyWith(markerDataList: markerList));
    }

    getStudentStops();
  }

  socket_io.Socket? socket;
  StreamSubscription<Position>? positionStream;
  final ScrollController scrollController = ScrollController();
  final pageFlipKey = GlobalKey<PageFlipBuilderState>();
  List<NoShowTimerModel> timerList = [];

  @override
  Future<void> close() {
    int index = 0;
    for (var model in timerList) {
      print(index);
      model.timer?.cancel();

      index++;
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

  void startSocketConnection() {
    print(';;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;');
    print(EndPoints.driverWebSocket);
    socket = socket_io.io(
      EndPoints.driverWebSocket,
      socket_io.OptionBuilder().setTransports(['websocket']).enableAutoConnect().build(),
    );

    setupListeners();
  }

  void setupListeners() {
    socket?.on('authenticated', (data) {
      print('authenticated'.toUpperCase());
      print('|||||||||||||||||||||||||');

      startUpdatePositionStream();
    });
    socket?.on('unauthorized', (data) {
      print('unauthorized'.toUpperCase());
      print('|||||||||||||||||||||||||');

      socket?.dispose();
      positionStream?.cancel();

      startSocketConnection();
    });
    socket?.on('received', (data) {
      print('received'.toUpperCase());
      print('||||||||||||||||||||||||');
      print(data.toString());
    });
    socket?.on('error', (data) {
      print('error'.toUpperCase());
      print('||||||||||||||||||||||||');
      print(data.toString());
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
      if (position != null) {
        socket?.emit('message', {
          "authToken": PrefService.getString(PrefKeys.tokens),
          "type": "update",
          "subType": "location.update",
          "data": {
            "route_id": state.tripDetails?.routeData.routeRecordId,
            "latitude": position.latitude,
            "longitude": position.longitude,
            "timestamp": DateTime.now().toYyyyMmDdHhMmSsUtc,
          }
        });
      }
    });
  }

  Future<void> getStudentStops({bool showLoader = true}) async {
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
          Map<String, dynamic>? jsonRouteData = state.tripDetails?.routeData
              .toJson();

          if (model.data?.stops != null) {
            jsonRouteData?['stops'] = model.data?.stops
                ?.map((v) => v.toJson())
                .toList();
          }

          Routes tripRoute = Routes.fromJson(jsonRouteData!);
          TripDetailArgs tripDetails = TripDetailArgs(
            routeData: tripRoute,
            isTripScreen: state.tripDetails!.isTripScreen,
          );

          refresh(state.copyWith(tripDetails: tripDetails));
        }
      } catch (e, stack) {
        showCatchToast(e.toString(), e, stack);
      }
      refresh(state.copyWith(loader: false));
    }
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

      double studentLatitude = (timeframe == "am" ? state.studentsList[index].pickupLatitude : state.studentsList[index].dropOffLatitude) ?? 0;
      double studentLongitude = (timeframe == "am" ? state.studentsList[index].dropOffLatitude : state.studentsList[index].dropOffLongitude) ?? 0;

      final userLocation = await getCurrentLocation();
      double nextStopDistance = Geolocator.distanceBetween(userLocation.latitude, userLocation.longitude, studentLatitude, studentLongitude);

      if(context.mounted) {
        if(remainingSeconds > 0 && newStatus == 'No_show') {
          showCustomTripToast(
            success: false,
            isSVGIcon: true,
            textStyle: styleW400S16,
            icon: AssetRes.redSquareExclamation,
            msg: context.l10n?.youShouldWaitForMoreMinutesBeforePick ?? '',
          );

        } else if(nextStopDistance > 2 || (studentLatitude == 0 || studentLongitude == 0)) {
          showCustomTripToast(
            success: false,
            isSVGIcon: true,
            textStyle: styleW400S16,
            icon: AssetRes.redSquareExclamation,
            msg: context.l10n?.youMustBeInGeofenceRadius ?? '',
          );

        } else {
          if (newStatus == 'Waiting') {
            List<Stop> stopsList = state.tripDetails?.routeData.stops ?? [];

            int currentStopIndex = stopsList.indexWhere((stop) => stop.stopId == stopId);

            if (currentStopIndex != -1) {
              stopsList[currentStopIndex].stopType = 'Waiting';
              stopsList[currentStopIndex].stopStatus = 'Finished';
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
            final userLocation = await getCurrentLocation();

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
              await getStudentStops();
            }
            if(newStatus == 'No_show' && context.mounted) {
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
      final remaining = (PrefService.getInt(PrefKeys.amStopWaitingTime) * 60) - timer.tick;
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
}
