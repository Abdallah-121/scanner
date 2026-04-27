import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_gap.dart';
import '../../domain/entities/booking_entity.dart';

class BookingCard extends StatelessWidget {
  const BookingCard({
    super.key,
    required this.booking,
    required this.isCancelling,
    required this.onCancel,
  });

  final BookingEntity booking;
  final bool isCancelling;
  final VoidCallback onCancel;

  bool get _isCancelled => booking.status == BookingStatus.cancelled;

  bool get _canCancel {
    if (_isCancelled) return false;

    final dateParts = booking.date.split('-');
    final timeParts = booking.startTime.split(':');

    if (dateParts.length != 3 || timeParts.length != 2) {
      return false;
    }

    final dateTime = DateTime(
      int.parse(dateParts[0]),
      int.parse(dateParts[1]),
      int.parse(dateParts[2]),
      int.parse(timeParts[0]),
      int.parse(timeParts[1]),
    );

    return dateTime.isAfter(DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _isCancelled ? AppColors.error : AppColors.success;
    final statusText = _isCancelled ? 'ملغي' : 'محجوز';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(26),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BookingTopRow(
            scannerName: booking.scannerName,
            statusText: statusText,
            statusColor: statusColor,
          ),
          const AppGap.xl(),
          _BookingInfoGrid(booking: booking),
          if (_canCancel) ...[
            const AppGap.xl(),
            AppButton(
              text: 'إلغاء الحجز',
              icon: Icons.close_rounded,
              type: AppButtonType.danger,
              isLoading: isCancelling,
              onPressed: isCancelling ? null : onCancel,
            ),
          ],
        ],
      ),
    );
  }
}

class _BookingTopRow extends StatelessWidget {
  const _BookingTopRow({
    required this.scannerName,
    required this.statusText,
    required this.statusColor,
  });

  final String scannerName;
  final String statusText;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(
            Icons.document_scanner_outlined,
            color: AppColors.primary,
            size: 28,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            scannerName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: statusColor.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            statusText,
            style: TextStyle(
              color: statusColor,
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }
}

class _BookingInfoGrid extends StatelessWidget {
  const _BookingInfoGrid({required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _BookingInfoRow(
          icon: Icons.calendar_today_outlined,
          title: 'التاريخ',
          value: booking.date,
        ),
        const AppGap.md(),
        _BookingInfoRow(
          icon: Icons.schedule_rounded,
          title: 'الوقت',
          value: '${booking.startTime} - ${booking.endTime}',
        ),
      ],
    );
  }
}

class _BookingInfoRow extends StatelessWidget {
  const _BookingInfoRow({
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
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
