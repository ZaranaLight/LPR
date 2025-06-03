import 'package:lpr_driver/lpr_driver.dart';

part 'terms_of_use_state.dart';

class TermsOfUseCubit extends Cubit<TermsOfUseState> {
  TermsOfUseCubit() : super(TermsOfUseState());

  void refresh(TermsOfUseState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }
}
