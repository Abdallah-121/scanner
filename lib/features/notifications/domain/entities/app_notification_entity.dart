import 'package:equatable/equatable.dart';

class AppNotificationEntity extends Equatable {
  const AppNotificationEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.targetRole,
    required this.isRead,
    required this.createdAtLabel,
    this.bookingId,
    this.scannerId,
    this.scannerName,
    this.doctorId,
    this.doctorName,
    this.date,
    this.startTime,
    this.endTime,
  });

  final String id;
  final String title;
  final String body;
  final NotificationType type;
  final NotificationTargetRole targetRole;
  final bool isRead;
  final String createdAtLabel;

  final String? bookingId;
  final String? scannerId;
  final String? scannerName;
  final String? doctorId;
  final String? doctorName;
  final String? date;
  final String? startTime;
  final String? endTime;

  @override
  List<Object?> get props => [
    id,
    title,
    body,
    type,
    targetRole,
    isRead,
    createdAtLabel,
    bookingId,
    scannerId,
    scannerName,
    doctorId,
    doctorName,
    date,
    startTime,
    endTime,
  ];
}

enum NotificationType { bookingCreated, bookingCancelled, unknown }

enum NotificationTargetRole { admin, doctor }
