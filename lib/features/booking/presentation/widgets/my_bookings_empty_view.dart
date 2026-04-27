import 'package:flutter/material.dart';
import 'package:seraj/features/booking/presentation/cubit/my_bookings_state.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_gap.dart';

class MyBookingsEmptyView extends StatelessWidget {
  const MyBookingsEmptyView({super.key, required this.filter});

  final MyBookingsFilter filter;

  @override
  Widget build(BuildContext context) {
    final message = filter == MyBookingsFilter.upcoming
        ? 'لا يوجد حجوزات قادمة'
        : 'لا يوجد حجوزات سابقة';

    final subtitle = filter == MyBookingsFilter.upcoming
        ? 'عند حجز موعد جديد سيظهر هنا'
        : 'الحجوزات المنتهية أو الملغية ستظهر هنا';

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.event_busy_outlined,
              color: AppColors.textMuted,
              size: 62,
            ),
            const AppGap.lg(),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const AppGap.sm(),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
