import '../../domain/entities/app_notification_entity.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../datasources/notifications_remote_datasource.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  const NotificationsRepositoryImpl(this._remoteDataSource);

  final NotificationsRemoteDataSource _remoteDataSource;

  @override
  Future<void> createBookingCreatedNotification({
    required String bookingId,
    required String scannerId,
    required String scannerName,
    required String doctorId,
    required String doctorName,
    required String date,
    required String startTime,
    required String endTime,
  }) {
    return _remoteDataSource.createBookingCreatedNotification(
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

  @override
  Future<void> createBookingCancelledNotification({
    required String bookingId,
    required String scannerId,
    required String scannerName,
    required String doctorId,
    required String doctorName,
    required String date,
    required String startTime,
    required String endTime,
  }) {
    return _remoteDataSource.createBookingCancelledNotification(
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

  @override
  Future<List<AppNotificationEntity>> getAdminNotifications() {
    return _remoteDataSource.getAdminNotifications();
  }

  @override
  Future<void> markNotificationAsRead({required String notificationId}) {
    return _remoteDataSource.markNotificationAsRead(
      notificationId: notificationId,
    );
  }
}
