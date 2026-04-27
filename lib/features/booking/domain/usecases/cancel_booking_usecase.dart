import '../../../notifications/domain/usecases/create_booking_cancelled_notification_usecase.dart';
import '../repositories/bookings_repository.dart';

class CancelBookingUseCase {
  const CancelBookingUseCase({
    required BookingsRepository bookingsRepository,
    required CreateBookingCancelledNotificationUseCase
    createBookingCancelledNotificationUseCase,
  }) : _bookingsRepository = bookingsRepository,
       _createBookingCancelledNotificationUseCase =
           createBookingCancelledNotificationUseCase;

  final BookingsRepository _bookingsRepository;
  final CreateBookingCancelledNotificationUseCase
  _createBookingCancelledNotificationUseCase;

  Future<void> call({required String bookingId}) async {
    final booking = await _bookingsRepository.cancelBooking(
      bookingId: bookingId,
    );

    await _createBookingCancelledNotificationUseCase(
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
