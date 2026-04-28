import '../entities/app_notification_entity.dart';
import '../repositories/notifications_repository.dart';

class GetAdminNotificationsUseCase {
  const GetAdminNotificationsUseCase(this._repository);

  final NotificationsRepository _repository;

  Future<List<AppNotificationEntity>> call() {
    return _repository.getAdminNotifications();
  }
}
