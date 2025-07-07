import 'package:lpr_driver/lpr_driver.dart';

part 'trip_tracking_state.dart';

class TripTrackingCubit extends Cubit<TripTrackingState> {
  TripTrackingCubit(TripDetailArgs? argsModel) : super(TripTrackingState()) {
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

    debugPrint('---------------------------------------');
    print(state.markerDataList);
    debugPrint('---------------------------------------');

    getStudentStops(argsModel?.routeData.routeRecordId);
  }

  final ScrollController scrollController = ScrollController();
  final pageFlipKey = GlobalKey<PageFlipBuilderState>();

  final Map<int, Timer> _timers = {};

  void refresh(TripTrackingState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  Future<void> getStudentStops(routeRecordId, {bool showLoader = true}) async {
    if (!state.loader) {
      try {
        if (showLoader) {
          refresh(state.copyWith(loader: true));
        }

        final model = await MyTripsApi.getTripStops(routeRecordId: routeRecordId);

        if (model != null) {
          Map<String, dynamic>? jsonRouteData = state.tripDetails?.routeData.toJson();

          if(model.data?.stops != null) {
            jsonRouteData?['stops'] = model.data?.stops?.map((v) => v.toJson()).toList();
          }

          Routes tripRoute = Routes.fromJson(jsonRouteData!);
          TripDetailArgs tripDetails = TripDetailArgs(
            routeData: tripRoute,
            isScheduleScreen: state.tripDetails!.isScheduleScreen,
          );

          refresh(state.copyWith(tripDetails: tripDetails));
        }
      } catch (e, stack) {
        showCatchToast(e.toString(), e, stack);
      }
      refresh(state.copyWith(loader: false));
    }
  }

  Future<void> updateStatus(int index, String newStatus, int? studentId, int? stopId, {bool showLoader = true}) async {
    try {
      if (showLoader) {
        refresh(state.copyWith(loader: true));
      }

      if(newStatus == 'WAITING') {
        List<Stop> stopsList = state.tripDetails?.routeData.stops ?? [];

        int currentStopIndex = stopsList.indexWhere((stop) => stop.stopId == stopId);
        if(currentStopIndex != -1) {
          stopsList[currentStopIndex].stopStatus = 'WAITING';
        }
        Map<String, dynamic>? jsonRouteData = state.tripDetails?.routeData.toJson();

        jsonRouteData?['stops'] = stopsList.map((v) => v.toJson()).toList();

        Routes tripRoute = Routes.fromJson(jsonRouteData!);
        TripDetailArgs tripDetails = TripDetailArgs(
          routeData: tripRoute,
          isScheduleScreen: state.tripDetails!.isScheduleScreen,
        );

        refresh(state.copyWith(tripDetails: tripDetails));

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
          await getStudentStops(state.tripDetails?.routeData.routeRecordId);
        }
        // if(newStatus != 'NO_SHOW') {
        //   startCountdown(index);
        // }
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    refresh(state.copyWith(loader: false));
  }

  void startCountdown(int index) {
    cancelCountdown(index);
    _timers[index] = Timer.periodic(const Duration(seconds: 1), (timer) {
      final updatedList = List<Student>.from(state.studentsList);
      final student = updatedList[index];
      final remaining = student.remainingSeconds;
      if (remaining! <= 1) {
        timer.cancel();
        _timers.remove(index);
        updatedList[index].remainingSeconds = 0;
      } else {
        updatedList[index].remainingSeconds = remaining - 1;
      }
      refresh(state.copyWith(studentsList: updatedList));
    });
  }

  void cancelCountdown(int index) {
    _timers[index]?.cancel();
    _timers.remove(index);
  }

  String formatSeconds(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  flipView() {
    refresh(state.copyWith(isMapScreen: !state.isMapScreen));
  }
}
