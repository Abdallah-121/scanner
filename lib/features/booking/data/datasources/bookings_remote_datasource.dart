import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/firebase/firebase_collections.dart';
import '../models/booking_model.dart';

abstract class BookingsRemoteDataSource {
  Future<List<BookingModel>> getScannerBookingsByDate({
    required String scannerId,
    required String date,
  });

  Future<List<BookingModel>> getMyBookings();

  Future<BookingModel> createBooking({
    required String scannerId,
    required String scannerName,
    required String date,
    required String startTime,
    required String endTime,
  });

  Future<List<BookingModel>> getAllBookings();

  Future<BookingModel> cancelBooking({required String bookingId});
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
  Future<List<BookingModel>> getAllBookings() async {
    final snapshot = await _firestore
        .collection(FirebaseCollections.bookings)
        .get();

    final bookings = snapshot.docs.map((doc) {
      return BookingModel.fromMap(id: doc.id, map: doc.data());
    }).toList();

    bookings.sort((a, b) {
      final first = '${a.date} ${a.startTime}';
      final second = '${b.date} ${b.startTime}';
      return second.compareTo(first);
    });

    return bookings;
  }

  @override
  Future<BookingModel> createBooking({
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

    final bookingData = {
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
    };

    await _firestore.runTransaction((transaction) async {
      final currentDoc = await transaction.get(bookingRef);

      if (currentDoc.exists) {
        final status = currentDoc.data()?['status'] as String?;

        if (status == 'booked') {
          throw Exception('This slot is already booked.');
        }
      }

      transaction.set(bookingRef, bookingData);
    });

    return BookingModel.fromMap(id: bookingId, map: bookingData);
  }

  String _buildBookingId({
    required String scannerId,
    required String date,
    required String startTime,
  }) {
    final safeTime = startTime.replaceAll(':', '-');
    return '${scannerId}_${date}_$safeTime';
  }

  @override
  Future<List<BookingModel>> getMyBookings() async {
    final firebaseUser = _firebaseAuth.currentUser;

    if (firebaseUser == null) {
      throw Exception('User is not authenticated.');
    }

    final snapshot = await _firestore
        .collection(FirebaseCollections.bookings)
        .where('doctorId', isEqualTo: firebaseUser.uid)
        .get();

    final bookings = snapshot.docs.map((doc) {
      return BookingModel.fromMap(id: doc.id, map: doc.data());
    }).toList();

    bookings.sort((a, b) {
      final first = '${a.date} ${a.startTime}';
      final second = '${b.date} ${b.startTime}';
      return second.compareTo(first);
    });

    return bookings;
  }

  @override
  Future<BookingModel> cancelBooking({required String bookingId}) async {
    final firebaseUser = _firebaseAuth.currentUser;

    if (firebaseUser == null) {
      throw Exception('User is not authenticated.');
    }

    final bookingRef = _firestore
        .collection(FirebaseCollections.bookings)
        .doc(bookingId);

    late Map<String, dynamic> updatedBookingData;

    await _firestore.runTransaction((transaction) async {
      final bookingDoc = await transaction.get(bookingRef);

      if (!bookingDoc.exists) {
        throw Exception('Booking was not found.');
      }

      final data = bookingDoc.data();

      if (data == null) {
        throw Exception('Booking data is empty.');
      }

      final doctorId = data['doctorId'] as String? ?? '';

      if (doctorId != firebaseUser.uid) {
        throw Exception('You cannot cancel this booking.');
      }

      final status = data['status'] as String? ?? '';

      if (status == 'cancelled') {
        throw Exception('Booking is already cancelled.');
      }

      updatedBookingData = {...data, 'status': 'cancelled'};

      transaction.update(bookingRef, {
        'status': 'cancelled',
        'cancelledAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    });

    return BookingModel.fromMap(id: bookingId, map: updatedBookingData);
  }
}
