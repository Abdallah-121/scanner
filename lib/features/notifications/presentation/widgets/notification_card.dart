import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_gap.dart';
import '../../domain/entities/app_notification_entity.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    required this.isUpdating,
    required this.onMarkAsRead,
  });

  final AppNotificationEntity notification;
  final bool isUpdating;
  final VoidCallback? onMarkAsRead;

  @override
  Widget build(BuildContext context) {
    final icon = _getIcon(notification.type);
    final color = _getColor(notification.type);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: notification.isRead
            ? AppColors.surface
            : AppColors.primary.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(26),
        boxShadow: AppShadows.soft,
        border: Border.all(
          color: notification.isRead
              ? AppColors.border
              : AppColors.primary.withValues(alpha: 0.16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _NotificationTopRow(
            title: notification.title,
            createdAtLabel: notification.createdAtLabel,
            icon: icon,
            color: color,
            isRead: notification.isRead,
          ),
          const AppGap.lg(),
          Text(
            notification.body,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1.5,
            ),
          ),
          if (_hasDetails(notification)) ...[
            const AppGap.lg(),
            _NotificationDetails(notification: notification),
          ],
          if (!notification.isRead) ...[
            const AppGap.xl(),
            AppButton(
              text: 'تعليم كمقروء',
              icon: Icons.check_rounded,
              isLoading: isUpdating,
              onPressed: isUpdating ? null : onMarkAsRead,
            ),
          ],
        ],
      ),
    );
  }

  bool _hasDetails(AppNotificationEntity notification) {
    return notification.scannerName != null ||
        notification.doctorName != null ||
        notification.date != null;
  }

  IconData _getIcon(NotificationType type) {
    return switch (type) {
      NotificationType.bookingCreated => Icons.event_available_outlined,
      NotificationType.bookingCancelled => Icons.event_busy_outlined,
      NotificationType.unknown => Icons.notifications_none_rounded,
    };
  }

  Color _getColor(NotificationType type) {
    return switch (type) {
      NotificationType.bookingCreated => AppColors.success,
      NotificationType.bookingCancelled => AppColors.error,
      NotificationType.unknown => AppColors.info,
    };
  }
}

class _NotificationTopRow extends StatelessWidget {
  const _NotificationTopRow({
    required this.title,
    required this.createdAtLabel,
    required this.icon,
    required this.color,
    required this.isRead,
  });

  final String title;
  final String createdAtLabel;
  final IconData icon;
  final Color color;
  final bool isRead;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  if (!isRead) ...[
                    const SizedBox(width: 8),
                    Container(
                      width: 9,
                      height: 9,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ],
              ),
              if (createdAtLabel.isNotEmpty) ...[
                const SizedBox(height: 5),
                Text(
                  createdAtLabel,
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _NotificationDetails extends StatelessWidget {
  const _NotificationDetails({required this.notification});

  final AppNotificationEntity notification;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (notification.doctorName != null)
          _DetailRow(
            icon: Icons.person_outline,
            title: 'الدكتور',
            value: notification.doctorName!,
          ),
        if (notification.doctorName != null) const AppGap.md(),
        if (notification.scannerName != null)
          _DetailRow(
            icon: Icons.document_scanner_outlined,
            title: 'السكنر',
            value: notification.scannerName!,
          ),
        if (notification.scannerName != null) const AppGap.md(),
        if (notification.date != null)
          _DetailRow(
            icon: Icons.calendar_today_outlined,
            title: 'التاريخ',
            value: notification.date!,
          ),
        if (notification.date != null) const AppGap.md(),
        if (notification.startTime != null && notification.endTime != null)
          _DetailRow(
            icon: Icons.schedule_rounded,
            title: 'الوقت',
            value: '${notification.startTime} - ${notification.endTime}',
          ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
