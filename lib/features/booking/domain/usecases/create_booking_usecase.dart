import '../repositories/bookings_repository.dart';

class CreateBookingUseCase {
  const CreateBookingUseCase(this._repository);

  final BookingsRepository _repository;

  Future<void> call({
    required String scannerId,
    required String scannerName,
    required String date,
    required String startTime,
    required String endTime,
  }) {
    return _repository.createBooking(
      scannerId: scannerId,
      scannerName: scannerName,
      date: date,
      startTime: startTime,
      endTime: endTime,
    );
  }
}
