import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/app_notification_entity.dart';

class AppNotificationModel extends AppNotificationEntity {
  const AppNotificationModel({
    required super.id,
    required super.title,
    required super.body,
    required super.type,
    required super.targetRole,
    required super.isRead,
    required super.createdAtLabel,
    super.bookingId,
    super.scannerId,
    super.scannerName,
    super.doctorId,
    super.doctorName,
    super.date,
    super.startTime,
    super.endTime,
  });

  factory AppNotificationModel.fromMap({
    required String id,
    required Map<String, dynamic> map,
  }) {
    return AppNotificationModel(
      id: id,
      title: map['title'] as String? ?? '',
      body: map['body'] as String? ?? '',
      type: _typeFromString(map['type'] as String?),
      targetRole: _targetRoleFromString(map['targetRole'] as String?),
      isRead: map['isRead'] as bool? ?? false,
      createdAtLabel: _formatCreatedAt(map['createdAt']),
      bookingId: map['bookingId'] as String?,
      scannerId: map['scannerId'] as String?,
      scannerName: map['scannerName'] as String?,
      doctorId: map['doctorId'] as String?,
      doctorName: map['doctorName'] as String?,
      date: map['date'] as String?,
      startTime: map['startTime'] as String?,
      endTime: map['endTime'] as String?,
    );
  }

  static NotificationType _typeFromString(String? value) {
    switch (value) {
      case 'booking_created':
        return NotificationType.bookingCreated;
      case 'booking_cancelled':
        return NotificationType.bookingCancelled;
      default:
        return NotificationType.unknown;
    }
  }

  static NotificationTargetRole _targetRoleFromString(String? value) {
    switch (value) {
      case 'doctor':
        return NotificationTargetRole.doctor;
      case 'admin':
      default:
        return NotificationTargetRole.admin;
    }
  }

  static String _formatCreatedAt(dynamic value) {
    if (value is! Timestamp) {
      return '';
    }

    final dateTime = value.toDate();
    return DateFormat('yyyy-MM-dd • HH:mm').format(dateTime);
  }
}
