import 'package:lpr_driver/lpr_driver.dart';

part 'trips_state.dart';

class TripsCubit extends Cubit<TripsState> {
  TripsCubit() : super(TripsState(selectedIndex: 0,previousIndex: 0));

  void refresh(TripsState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }
  void changeTab(int index) {
    refresh(state.copyWith(
      previousIndex: state.selectedIndex,
      selectedIndex: index,
    ));
  }
  // void changeTab(int index) {
  //   refresh(state.copyWith(selectedIndex: index));
  // }
}
