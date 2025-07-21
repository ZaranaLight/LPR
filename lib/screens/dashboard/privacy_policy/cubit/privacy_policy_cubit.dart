import 'package:lpr_driver/lpr_driver.dart';

part 'privacy_policy_state.dart';

class PrivacyPolicyCubit extends Cubit<PrivacyPolicyState> {
  PrivacyPolicyCubit() : super(PrivacyPolicyState()) {
    fetchPrivacyPolicy();
  }

  void refresh(PrivacyPolicyState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  Future<void> fetchPrivacyPolicy() async {
    try {
      refresh(state.copyWith(loader: true));

      final model = await AppSettingsApi.getPrivacyPolicies();

      if (model != null && model.success == true) {
        refresh(state.copyWith(privacyPolicyText: model.data?.html));
      }
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    refresh(state.copyWith(loader: false));
  }
}
