import '../../domain/entities/booking_entity.dart';
import '../../domain/repositories/bookings_repository.dart';
import '../datasources/bookings_remote_datasource.dart';

class BookingsRepositoryImpl implements BookingsRepository {
  const BookingsRepositoryImpl(this._remoteDataSource);

  final BookingsRemoteDataSource _remoteDataSource;

  @override
  Future<List<BookingEntity>> getScannerBookingsByDate({
    required String scannerId,
    required String date,
  }) {
    return _remoteDataSource.getScannerBookingsByDate(
      scannerId: scannerId,
      date: date,
    );
  }

  @override
  Future<BookingEntity> createBooking({
    required String scannerId,
    required String scannerName,
    required String date,
    required String startTime,
    required String endTime,
  }) {
    return _remoteDataSource.createBooking(
      scannerId: scannerId,
      scannerName: scannerName,
      date: date,
      startTime: startTime,
      endTime: endTime,
    );
  }

  @override
  Future<List<BookingEntity>> getMyBookings() {
    return _remoteDataSource.getMyBookings();
  }

  @override
  Future<BookingEntity> cancelBooking({required String bookingId}) {
    return _remoteDataSource.cancelBooking(bookingId: bookingId);
  }

  @override
  Future<List<BookingEntity>> getAllBookings() {
    return _remoteDataSource.getAllBookings();
  }
}
