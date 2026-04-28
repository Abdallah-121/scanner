import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/app_notification_entity.dart';
import '../../domain/usecases/get_admin_notifications_usecase.dart';
import '../../domain/usecases/mark_notification_as_read_usecase.dart';

part 'admin_notifications_state.dart';

class AdminNotificationsCubit extends Cubit<AdminNotificationsState> {
  AdminNotificationsCubit({
    required GetAdminNotificationsUseCase getAdminNotificationsUseCase,
    required MarkNotificationAsReadUseCase markNotificationAsReadUseCase,
  }) : _getAdminNotificationsUseCase = getAdminNotificationsUseCase,
       _markNotificationAsReadUseCase = markNotificationAsReadUseCase,
       super(const AdminNotificationsInitial());

  final GetAdminNotificationsUseCase _getAdminNotificationsUseCase;
  final MarkNotificationAsReadUseCase _markNotificationAsReadUseCase;

  Future<void> getNotifications() async {
    emit(const AdminNotificationsLoading());

    try {
      final notifications = await _getAdminNotificationsUseCase();

      emit(AdminNotificationsLoaded(notifications: notifications));
    } catch (_) {
      emit(const AdminNotificationsFailure('تعذر تحميل الإشعارات'));
    }
  }

  Future<void> markAsRead(String notificationId) async {
    final currentState = state;

    if (currentState is! AdminNotificationsLoaded) return;

    emit(currentState.copyWith(updatingNotificationId: notificationId));

    try {
      await _markNotificationAsReadUseCase(notificationId: notificationId);

      final updatedNotifications = currentState.notifications.map((item) {
        if (item.id != notificationId) return item;

        return AppNotificationEntity(
          id: item.id,
          title: item.title,
          body: item.body,
          type: item.type,
          targetRole: item.targetRole,
          isRead: true,
          createdAtLabel: item.createdAtLabel,
          bookingId: item.bookingId,
          scannerId: item.scannerId,
          scannerName: item.scannerName,
          doctorId: item.doctorId,
          doctorName: item.doctorName,
          date: item.date,
          startTime: item.startTime,
          endTime: item.endTime,
        );
      }).toList();

      emit(AdminNotificationsLoaded(notifications: updatedNotifications));
    } catch (_) {
      emit(
        currentState.copyWith(
          updatingNotificationId: null,
          failureMessage: 'تعذر تعليم الإشعار كمقروء',
        ),
      );
    }
  }
}
