import '../repositories/notifications_repository.dart';

class CreateBookingCancelledNotificationUseCase {
  const CreateBookingCancelledNotificationUseCase(this._repository);

  final NotificationsRepository _repository;

  Future<void> call({
    required String bookingId,
    required String scannerId,
    required String scannerName,
    required String doctorId,
    required String doctorName,
    required String date,
    required String startTime,
    required String endTime,
  }) {
    return _repository.createBookingCancelledNotification(
      bookingId: bookingId,
      scannerId: scannerId,
      scannerName: scannerName,
      doctorId: doctorId,
      doctorName: doctorName,
      date: date,
      startTime: startTime,
      endTime: endTime,
    );
  }
}
