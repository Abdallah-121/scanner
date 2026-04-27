import '../../../notifications/domain/usecases/create_booking_created_notification_usecase.dart';
import '../repositories/bookings_repository.dart';

class CreateBookingUseCase {
  const CreateBookingUseCase({
    required BookingsRepository bookingsRepository,
    required CreateBookingCreatedNotificationUseCase
    createBookingCreatedNotificationUseCase,
  }) : _bookingsRepository = bookingsRepository,
       _createBookingCreatedNotificationUseCase =
           createBookingCreatedNotificationUseCase;

  final BookingsRepository _bookingsRepository;
  final CreateBookingCreatedNotificationUseCase
  _createBookingCreatedNotificationUseCase;

  Future<void> call({
    required String scannerId,
    required String scannerName,
    required String date,
    required String startTime,
    required String endTime,
  }) async {
    final booking = await _bookingsRepository.createBooking(
      scannerId: scannerId,
      scannerName: scannerName,
      date: date,
      startTime: startTime,
      endTime: endTime,
    );

    await _createBookingCreatedNotificationUseCase(
      bookingId: booking.id,
      scannerId: booking.scannerId,
      scannerName: booking.scannerName,
      doctorId: booking.doctorId,
      doctorName: booking.doctorName,
      date: booking.date,
      startTime: booking.startTime,
      endTime: booking.endTime,
    );
  }
}
