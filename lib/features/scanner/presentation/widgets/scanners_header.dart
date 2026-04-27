import 'package:flutter/material.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';

import '../../../../core/theme/app_colors.dart';

class ScannersHeader extends StatelessWidget {
  const ScannersHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final iconSize = context.responsiveValue(
      mobile: 58,
      tablet: 66,
      desktop: 70,
    );

    return Row(
      children: [
        Container(
          width: iconSize,
          height: iconSize,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Icon(
            Icons.document_scanner_outlined,
            color: AppColors.primary,
            size: context.responsiveValue(mobile: 32, tablet: 36, desktop: 38),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'اختر السكنر',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'اختر الجهاز المناسب لعرض المواعيد المتاحة',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: context.responsiveValue(
                    mobile: 14,
                    tablet: 15,
                    desktop: 16,
                  ),
                  fontWeight: FontWeight.w600,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
