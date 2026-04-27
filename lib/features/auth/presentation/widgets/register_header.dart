import 'package:flutter/material.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_gap.dart';

class RegisterHeader extends StatelessWidget {
  const RegisterHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final iconSize = context.responsiveValue(
      mobile: 74,
      tablet: 84,
      desktop: 88,
    );

    return Column(
      children: [
        Container(
          width: iconSize,
          height: iconSize,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(26),
          ),
          child: Icon(
            Icons.person_add_alt_1_rounded,
            color: AppColors.primary,
            size: context.responsiveValue(mobile: 36, tablet: 42, desktop: 44),
          ),
        ),
        const AppGap.xl(),
        Text(
          'إنشاء حساب دكتور',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: context.responsiveValue(
              mobile: 25,
              tablet: 29,
              desktop: 31,
            ),
            fontWeight: FontWeight.w900,
            height: 1.15,
          ),
        ),
        const AppGap.sm(),
        Text(
          'أنشئ حسابك لحجز مواعيد السكنر بسهولة',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: context.responsiveValue(
              mobile: 14,
              tablet: 15,
              desktop: 16,
            ),
            fontWeight: FontWeight.w600,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
