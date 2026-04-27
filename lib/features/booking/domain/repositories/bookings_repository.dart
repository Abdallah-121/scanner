import '../entities/booking_entity.dart';

abstract class BookingsRepository {
  Future<List<BookingEntity>> getScannerBookingsByDate({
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
