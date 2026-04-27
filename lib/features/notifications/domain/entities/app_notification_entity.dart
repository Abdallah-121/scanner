import 'package:equatable/equatable.dart';

class AppNotificationEntity extends Equatable {
  const AppNotificationEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.targetRole,
    required this.isRead,
  });

  final String id;
  final String title;
  final String body;
  final NotificationType type;
  final NotificationTargetRole targetRole;
  final bool isRead;

  @override
  List<Object?> get props => [id, title, body, type, targetRole, isRead];
}

enum NotificationType { bookingCreated, bookingCancelled }

enum NotificationTargetRole { admin, doctor }
