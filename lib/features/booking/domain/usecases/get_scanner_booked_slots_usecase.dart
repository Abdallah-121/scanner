import '../entities/booking_entity.dart';
import '../repositories/bookings_repository.dart';

class GetScannerBookedSlotsUseCase {
  const GetScannerBookedSlotsUseCase(this._repository);

  final BookingsRepository _repository;

  Future<List<BookingEntity>> call({
    required String scannerId,
    required String date,
  }) {
    return _repository.getScannerBookingsByDate(
      scannerId: scannerId,
      date: date,
    );
  }
}
