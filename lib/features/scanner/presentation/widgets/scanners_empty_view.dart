import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_gap.dart';

class ScannersEmptyView extends StatelessWidget {
  const ScannersEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.document_scanner_outlined,
            color: AppColors.textMuted,
            size: 58,
          ),
          AppGap.lg(),
          Text(
            'لا يوجد سكنرات متاحة حالياً',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          AppGap.sm(),
          Text(
            'سيتم عرض السكنرات هنا عند إضافتها من الإدارة',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
