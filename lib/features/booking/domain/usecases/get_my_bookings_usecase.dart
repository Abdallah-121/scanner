import '../entities/booking_entity.dart';
import '../repositories/bookings_repository.dart';

class GetMyBookingsUseCase {
  const GetMyBookingsUseCase(this._repository);

  final BookingsRepository _repository;

  Future<List<BookingEntity>> call() {
    return _repository.getMyBookings();
  }
}
