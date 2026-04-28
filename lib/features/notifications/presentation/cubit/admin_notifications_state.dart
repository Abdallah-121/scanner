part of 'admin_notifications_cubit.dart';

sealed class AdminNotificationsState extends Equatable {
  const AdminNotificationsState();

  @override
  List<Object?> get props => [];
}

final class AdminNotificationsInitial extends AdminNotificationsState {
  const AdminNotificationsInitial();
}

final class AdminNotificationsLoading extends AdminNotificationsState {
  const AdminNotificationsLoading();
}

final class AdminNotificationsFailure extends AdminNotificationsState {
  const AdminNotificationsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class AdminNotificationsLoaded extends AdminNotificationsState {
  const AdminNotificationsLoaded({
    required this.notifications,
    this.updatingNotificationId,
    this.failureMessage,
  });

  final List<AppNotificationEntity> notifications;
  final String? updatingNotificationId;
  final String? failureMessage;

  int get unreadCount {
    return notifications.where((item) => !item.isRead).length;
  }

  AdminNotificationsLoaded copyWith({
    List<AppNotificationEntity>? notifications,
    String? updatingNotificationId,
    String? failureMessage,
  }) {
    return AdminNotificationsLoaded(
      notifications: notifications ?? this.notifications,
      updatingNotificationId: updatingNotificationId,
      failureMessage: failureMessage,
    );
  }

  @override
  List<Object?> get props => [
    notifications,
    updatingNotificationId,
    failureMessage,
  ];
}
