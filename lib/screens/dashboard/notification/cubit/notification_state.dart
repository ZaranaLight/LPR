part of 'notification_cubit.dart';

class NotificationState extends Equatable {
  const NotificationState({this.loader = false, this.notifications = const []});

  final bool loader;
  final List<NotificationModel> notifications;

  NotificationState copyWith({
    bool? loader,
    int? selectedIndex,
    List<NotificationModel>? notifications,
  }) {
    return NotificationState(
      loader: loader ?? this.loader,
      notifications: notifications ?? this.notifications,
    );
  }

  @override
  List<Object?> get props => [loader];
}
