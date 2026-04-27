import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_gap.dart';
import '../../domain/entities/booking_entity.dart';

class CancelBookingDialog extends StatelessWidget {
  const CancelBookingDialog({
    super.key,
    required this.booking,
    required this.onConfirm,
  });

  final BookingEntity booking;
  final VoidCallback onConfirm;

  static Future<void> show(
    BuildContext context, {
    required BookingEntity booking,
    required VoidCallback onConfirm,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) {
        return CancelBookingDialog(booking: booking, onConfirm: onConfirm);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      contentPadding: const EdgeInsets.all(24),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.error.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(26),
            ),
            child: const Icon(
              Icons.event_busy_outlined,
              color: AppColors.error,
              size: 38,
            ),
          ),
          const AppGap.xl(),
          const Text(
            'إلغاء الحجز؟',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const AppGap.sm(),
          Text(
            'هل أنت متأكد أنك تريد إلغاء موعد ${booking.scannerName} بتاريخ ${booking.date} من ${booking.startTime} إلى ${booking.endTime}؟',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1.5,
            ),
          ),
          const AppGap.xxl(),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: 'تراجع',
                  type: AppButtonType.secondary,
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ),
              const AppGap.horizontalMd(),
              Expanded(
                child: AppButton(
                  text: 'إلغاء',
                  type: AppButtonType.danger,
                  onPressed: () {
                    Navigator.of(context).pop();
                    onConfirm();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
