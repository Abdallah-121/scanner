import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/firebase/firebase_collections.dart';
import '../models/app_notification_model.dart';

abstract class NotificationsRemoteDataSource {
  Future<void> createBookingCreatedNotification({
    required String bookingId,
    required String scannerId,
    required String scannerName,
    required String doctorId,
    required String doctorName,
    required String date,
    required String startTime,
    required String endTime,
  });

  Future<void> createBookingCancelledNotification({
    required String bookingId,
    required String scannerId,
    required String scannerName,
    required String doctorId,
    required String doctorName,
    required String date,
    required String startTime,
    required String endTime,
  });

  Future<List<AppNotificationModel>> getAdminNotifications();

  Future<void> markNotificationAsRead({required String notificationId});
}

class NotificationsRemoteDataSourceImpl
    implements NotificationsRemoteDataSource {
  const NotificationsRemoteDataSourceImpl({
    required FirebaseFirestore firestore,
  }) : _firestore = firestore;

  final FirebaseFirestore _firestore;

  @override
  Future<void> createBookingCreatedNotification({
    required String bookingId,
    required String scannerId,
    required String scannerName,
    required String doctorId,
    required String doctorName,
    required String date,
    required String startTime,
    required String endTime,
  }) async {
    final notificationRef = _firestore
        .collection(FirebaseCollections.notifications)
        .doc();

    await notificationRef.set({
      'id': notificationRef.id,
      'title': 'حجز جديد',
      'body':
          'الدكتور $doctorName حجز موعد على $scannerName بتاريخ $date من $startTime إلى $endTime',
      'type': 'booking_created',
      'targetRole': 'admin',
      'isRead': false,
      'bookingId': bookingId,
      'scannerId': scannerId,
      'scannerName': scannerName,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'date': date,
      'startTime': startTime,
      'endTime': endTime,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> createBookingCancelledNotification({
    required String bookingId,
    required String scannerId,
    required String scannerName,
    required String doctorId,
    required String doctorName,
    required String date,
    required String startTime,
    required String endTime,
  }) async {
    final notificationRef = _firestore
        .collection(FirebaseCollections.notifications)
        .doc();

    await notificationRef.set({
      'id': notificationRef.id,
      'title': 'إلغاء حجز',
      'body':
          'الدكتور $doctorName ألغى حجزه على $scannerName بتاريخ $date من $startTime إلى $endTime',
      'type': 'booking_cancelled',
      'targetRole': 'admin',
      'isRead': false,
      'bookingId': bookingId,
      'scannerId': scannerId,
      'scannerName': scannerName,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'date': date,
      'startTime': startTime,
      'endTime': endTime,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<List<AppNotificationModel>> getAdminNotifications() async {
    final snapshot = await _firestore
        .collection(FirebaseCollections.notifications)
        .where('targetRole', isEqualTo: 'admin')
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs.map((doc) {
      return AppNotificationModel.fromMap(id: doc.id, map: doc.data());
    }).toList();
  }

  @override
  Future<void> markNotificationAsRead({required String notificationId}) {
    return _firestore
        .collection(FirebaseCollections.notifications)
        .doc(notificationId)
        .update({'isRead': true, 'readAt': FieldValue.serverTimestamp()});
  }
}
