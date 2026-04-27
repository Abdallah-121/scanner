import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:seraj/features/booking/presentation/cubit/scanner_schedule_state.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_gap.dart';

class BookingConfirmationSheet extends StatelessWidget {
  const BookingConfirmationSheet({
    super.key,
    required this.scannerName,
    required this.date,
    required this.slot,
    required this.onConfirm,
  });

  final String scannerName;
  final DateTime date;
  final TimeSlotItem slot;
  final VoidCallback onConfirm;

  static Future<void> show(
    BuildContext context, {
    required String scannerName,
    required DateTime date,
    required TimeSlotItem slot,
    required VoidCallback onConfirm,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return BookingConfirmationSheet(
          scannerName: scannerName,
          date: date,
          slot: slot,
          onConfirm: onConfirm,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('yyyy-MM-dd').format(date);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 28),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 42,
            height: 5,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          const AppGap.xl(),
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(26),
            ),
            child: const Icon(
              Icons.event_available_outlined,
              color: AppColors.primary,
              size: 38,
            ),
          ),
          const AppGap.xl(),
          const Text(
            'تأكيد الحجز',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.w900,
            ),
          ),
          const AppGap.sm(),
          Text(
            'هل تريد حجز هذا الموعد؟',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const AppGap.xxl(),
          _InfoRow(title: 'السكنر', value: scannerName),
          const AppGap.md(),
          _InfoRow(title: 'التاريخ', value: formattedDate),
          const AppGap.md(),
          _InfoRow(
            title: 'الوقت',
            value: '${slot.startTime} - ${slot.endTime}',
          ),
          const AppGap.xxl(),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: 'إلغاء',
                  type: AppButtonType.secondary,
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ),
              const AppGap.horizontalMd(),
              Expanded(
                child: AppButton(
                  text: 'تأكيد',
                  icon: Icons.check_rounded,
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

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
