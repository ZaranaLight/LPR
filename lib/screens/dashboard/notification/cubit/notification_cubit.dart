import 'package:lpr_driver/lpr_driver.dart';
import 'package:lpr_driver/screens/dashboard/notification/model/notification_model_class.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(NotificationState()) {
    initial();
  }

  void refresh(NotificationState state) {
    if (!isClosed) {
      emit(state.copyWith());
    }
  }

  initial() {
    loadNotifications();
  }

  void loadNotifications() async {
    refresh(state.copyWith(loader: true));

    // Simulated delay
    await Future.delayed(Duration(seconds: 1));

    // Simulated notifications
    final List<NotificationModel> list = [
      NotificationModel(
        title: 'New Trip Assigned!',
        message: 'You have been assigned to a trip that will start on....',
        dateTime: DateTime.now(),
        isUnread: true,
      ),

      NotificationModel(
        title: 'Trip Reminder!',
        message: 'Your trip is scheduled to start at...',
        dateTime: DateTime.now(),
        isUnread: true,
      ),
      NotificationModel(
        title: 'Student Dropped Off!',
        message:
            'Cameron Williams has been dropped off safely. Check the next stop on your route.',
        dateTime: DateTime.now().subtract(Duration(days: 1)),
        isUnread: false,
      ),
      NotificationModel(
        title: 'Student Pick-up Confirmed!',
        message:
            'Cameron Williams has been picked up successfully. Proceed to the next stop.',
        dateTime: DateTime.now().subtract(Duration(days: 1)),
        isUnread: false,
      ),
    ];

    refresh(state.copyWith(loader: false, notifications: list));
  }
}
