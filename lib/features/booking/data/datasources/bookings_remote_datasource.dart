import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/firebase/firebase_collections.dart';
import '../models/booking_model.dart';

abstract class BookingsRemoteDataSource {
  Future<List<BookingModel>> getScannerBookingsByDate({
    required String scannerId,
    required String date,
  });

  Future<void> createBooking({
    required String scannerId,
    required String scannerName,
    required String date,
    required String startTime,
    required String endTime,
  });
}

class BookingsRemoteDataSourceImpl implements BookingsRemoteDataSource {
  const BookingsRemoteDataSourceImpl({
    required FirebaseFirestore firestore,
    required FirebaseAuth firebaseAuth,
  }) : _firestore = firestore,
       _firebaseAuth = firebaseAuth;

  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  @override
  Future<List<BookingModel>> getScannerBookingsByDate({
    required String scannerId,
    required String date,
  }) async {
    final snapshot = await _firestore
        .collection(FirebaseCollections.bookings)
        .where('scannerId', isEqualTo: scannerId)
        .where('date', isEqualTo: date)
        .where('status', isEqualTo: 'booked')
        .get();

    return snapshot.docs.map((doc) {
      return BookingModel.fromMap(id: doc.id, map: doc.data());
    }).toList();
  }

  @override
  Future<void> createBooking({
    required String scannerId,
    required String scannerName,
    required String date,
    required String startTime,
    required String endTime,
  }) async {
    final firebaseUser = _firebaseAuth.currentUser;

    if (firebaseUser == null) {
      throw Exception('User is not authenticated.');
    }

    final doctorDoc = await _firestore
        .collection(FirebaseCollections.users)
        .doc(firebaseUser.uid)
        .get();

    final doctorName = doctorDoc.data()?['name'] as String? ?? 'Doctor';

    final bookingId = _buildBookingId(
      scannerId: scannerId,
      date: date,
      startTime: startTime,
    );

    final bookingRef = _firestore
        .collection(FirebaseCollections.bookings)
        .doc(bookingId);

    await _firestore.runTransaction((transaction) async {
      final currentDoc = await transaction.get(bookingRef);

      if (currentDoc.exists) {
        final status = currentDoc.data()?['status'] as String?;

        if (status == 'booked') {
          throw Exception('This slot is already booked.');
        }
      }

      transaction.set(bookingRef, {
        'id': bookingId,
        'scannerId': scannerId,
        'scannerName': scannerName,
        'doctorId': firebaseUser.uid,
        'doctorName': doctorName,
        'date': date,
        'startTime': startTime,
        'endTime': endTime,
        'status': 'booked',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    });
  }

  String _buildBookingId({
    required String scannerId,
    required String date,
    required String startTime,
  }) {
    final safeTime = startTime.replaceAll(':', '-');
    return '${scannerId}_${date}_$safeTime';
  }
}
