import 'package:lpr_driver/lpr_driver.dart';

part 'terms_of_use_state.dart';

class TermsOfUseCubit extends Cubit<TermsOfUseState> {
  TermsOfUseCubit() : super(TermsOfUseState()) {
    fetchTermsOfUse();
  }

  void refresh(TermsOfUseState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  Future<void> fetchTermsOfUse() async {
    try {
      refresh(state.copyWith(loader: true));

      final model = await AppSettingsApi.getTermsOfUse();

      if (model != null && model.success == true) {
        refresh(state.copyWith(termsOfUseText: model.data?.html));
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    refresh(state.copyWith(loader: false));
  }
}
