import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';
import 'package:seraj/features/booking/presentation/pages/admin_bookings_page.dart';
import 'package:seraj/features/notifications/presentation/pages/admin_notifications_page.dart';
import 'package:seraj/features/scanner/presentation/pages/manage_scanners_page.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_gap.dart';
import 'admin_action_card.dart';

class AdminQuickActions extends StatelessWidget {
  const AdminQuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      AdminActionCard(
        title: 'إدارة السكنرات',
        subtitle: 'إضافة سكنر جديد أو تعطيل سكنر موجود',
        icon: Icons.document_scanner_outlined,
        onTap: () {
          context.push(ManageScannersPage.routePath);
        },
      ),
      AdminActionCard(
        title: 'حجوزات الأطباء',
        subtitle: 'مشاهدة كل الحجوزات الحالية والسابقة',
        icon: Icons.event_available_outlined,
        onTap: () {
          context.push(AdminBookingsPage.routePath);
        },
      ),
      AdminActionCard(
        title: 'الإشعارات',
        subtitle: 'متابعة عمليات الحجز والإلغاء',
        icon: Icons.notifications_none_rounded,
        onTap: () {
          context.push(AdminNotificationsPage.routePath);
        },
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'الإجراءات السريعة',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 21,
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
            crossAxisCount: context.isTablet ? 2 : 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: context.responsiveValue(
              mobile: 2.5,
              tablet: 2.0,
              desktop: 1.9,
            ),
            children: actions,
          ),
      ],
    );
  }
}
