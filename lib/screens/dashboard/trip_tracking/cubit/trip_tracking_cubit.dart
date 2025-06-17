import 'package:lpr_driver/lpr_driver.dart';

part 'trip_tracking_state.dart';

class TripTrackingCubit extends Cubit<TripTrackingState> {
  TripTrackingCubit() : super(TripTrackingState()){
    GoogleMapsNavigator.cleanup();
  }

  final ScrollController scrollController = ScrollController();
  final pageFlipKey = GlobalKey<PageFlipBuilderState>();

  final Map<int, Timer> _timers = {};

  void refresh(TripTrackingState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  void toggleTimeStart() {
    refresh(state.copyWith(isTimeStart: !state.isTimeStart));
  }

  void updateStatus(int index, int newStatus) {
    final updatedList = List<TripStop>.from(state.statusList);
    updatedList[index] = updatedList[index].copyWith(status: newStatus);
    refresh(state.copyWith(statusList: updatedList));
    refresh(state.copyWith(isTimeStart: true));
    startCountdown(index);
  }

  void updateStatusToNoShow(int index, int newStatus) {
    final updatedList = List<TripStop>.from(state.statusList);
    final current = updatedList[index];
    updatedList[index] = current.copyWith(status: newStatus);
    refresh(state.copyWith(statusList: updatedList));
  }

  void startCountdown(int index) {
    cancelCountdown(index);
    _timers[index] = Timer.periodic(const Duration(seconds: 1), (timer) {
      final updatedList = List<TripStop>.from(state.statusList);
      final stop = updatedList[index];
      final remaining = stop.remainingSeconds;
      if (remaining <= 1) {
        timer.cancel();
        _timers.remove(index);
        updatedList[index] = stop.copyWith(remainingSeconds: 0 /*, status: 4*/);
      } else {
        updatedList[index] = stop.copyWith(remainingSeconds: remaining - 1);
      }
      refresh(state.copyWith(statusList: updatedList));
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

  void toggleNoShowPopup(int index) {
    final current = state.showWaitPopupIndex;
    refresh(
      state.copyWith(showWaitPopupIndex: current == index ? null : index),
    );
  }

  ///---------------------------map navigation---------------------------///

  flipView() {
    refresh(state.copyWith(isMapScreen: !state.isMapScreen));
  }
}
