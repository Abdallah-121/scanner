abstract class NotificationsRepository {
  Future<void> createBookingCreatedNotification({
    required String bookingId,
    required String scannerId,
    required String scannerName,
    required String doctorId,
    required String doctorName,
    required String date,
    required String startTime,
    required String endTime,
  });

  Future<void> createBookingCancelledNotification({
    required String bookingId,
    required String scannerId,
    required String scannerName,
    required String doctorId,
    required String doctorName,
    required String date,
    required String startTime,
    required String endTime,
  });
}
