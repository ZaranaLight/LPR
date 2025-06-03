import 'package:lpr_driver/lpr_driver.dart';

part 'privacy_policy_state.dart';

class PrivacyPolicyCubit extends Cubit<PrivacyPolicyState> {
  PrivacyPolicyCubit() : super(PrivacyPolicyState());

  void refresh(PrivacyPolicyState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }
}
