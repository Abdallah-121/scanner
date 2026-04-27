import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/firebase/firebase_collections.dart';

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
}
