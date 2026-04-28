import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/feedback/app_snackbar.dart';
import '../../../../core/widgets/app_gap.dart';
import '../../../../core/widgets/app_loader.dart';
import '../cubit/admin_notifications_cubit.dart';
import 'admin_notifications_header.dart';
import 'notification_card.dart';
import 'notifications_empty_view.dart';
import 'notifications_error_view.dart';

class AdminNotificationsBody extends StatelessWidget {
  const AdminNotificationsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AdminNotificationsCubit, AdminNotificationsState>(
      listenWhen: (previous, current) {
        return current is AdminNotificationsLoaded &&
            current.failureMessage != null;
      },
      listener: (context, state) {
        if (state is! AdminNotificationsLoaded) return;

        if (state.failureMessage != null) {
          AppSnackbar.showError(context, message: state.failureMessage!);
        }
      },
      builder: (context, state) {
        if (state is AdminNotificationsLoading ||
            state is AdminNotificationsInitial) {
          return const AppLoader(message: 'جاري تحميل الإشعارات...');
        }

        if (state is AdminNotificationsFailure) {
          return NotificationsErrorView(
            message: state.message,
            onRetry: () {
              context.read<AdminNotificationsCubit>().getNotifications();
            },
          );
        }

        if (state is AdminNotificationsLoaded) {
          final notifications = state.notifications;

          return RefreshIndicator(
            onRefresh: () {
              return context.read<AdminNotificationsCubit>().getNotifications();
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AdminNotificationsHeader(unreadCount: state.unreadCount),
                  const AppGap.xxl(),
                  if (notifications.isEmpty)
                    const NotificationsEmptyView()
                  else
                    Column(
                      children: [
                        for (final notification in notifications) ...[
                          NotificationCard(
                            notification: notification,
                            isUpdating:
                                state.updatingNotificationId == notification.id,
                            onMarkAsRead: notification.isRead
                                ? null
                                : () {
                                    context
                                        .read<AdminNotificationsCubit>()
                                        .markAsRead(notification.id);
                                  },
                          ),
                          const AppGap.lg(),
                        ],
                      ],
                    ),
                ],
              ),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
