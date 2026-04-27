import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';
import 'package:seraj/features/booking/presentation/pages/my_bookings_page.dart';
import 'package:seraj/features/scanner/presentation/pages/scanners_page.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_gap.dart';
import 'doctor_home_action_card.dart';

class DoctorHomeQuickActions extends StatelessWidget {
  const DoctorHomeQuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      DoctorHomeActionCard(
        title: 'حجز موعد سكنر',
        subtitle: 'اختر السكنر والوقت المناسب للمريض',
        icon: Icons.document_scanner_outlined,
        onTap: () {
          context.go(ScannersPage.routePath);
        },
      ),
      DoctorHomeActionCard(
        title: 'حجوزاتي',
        subtitle: 'مشاهدة المواعيد الحالية والسابقة',
        icon: Icons.history_rounded,
        onTap: () {
          context.go(MyBookingsPage.routePath);
        },
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'ماذا تريد أن تفعل؟',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
        const AppGap.lg(),
        if (context.isMobile)
          Column(
            children: [
              for (final action in actions) ...[action, const AppGap.lg()],
            ],
          )
        else
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: context.responsiveValue(
              mobile: 2.4,
              tablet: 2.3,
              desktop: 2.5,
            ),
            children: actions,
          ),
      ],
    );
  }
}
