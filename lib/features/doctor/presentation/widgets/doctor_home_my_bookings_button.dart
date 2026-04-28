import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../booking/presentation/pages/my_bookings_page.dart';

class DoctorHomeMyBookingsButton extends StatelessWidget {
  const DoctorHomeMyBookingsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        onTap: () => context.push(MyBookingsPage.routePath),
        borderRadius: BorderRadius.circular(30),
        child: Container(
          padding: EdgeInsets.all(
            context.responsiveValue(mobile: 18, tablet: 20, desktop: 22),
          ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white, width: 1.4),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1E293B).withValues(alpha: 0.08),
                blurRadius: 30,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: const Row(
            children: [
              _MyBookingsIcon(),
              SizedBox(width: 16),
              Expanded(child: _MyBookingsText()),
              SizedBox(width: 12),
              _MyBookingsArrow(),
            ],
          ),
        ),
      ),
    );
  }
}

class _MyBookingsIcon extends StatelessWidget {
  const _MyBookingsIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 62,
      height: 62,
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Icon(
        Icons.event_available_rounded,
        color: Colors.white,
        size: 30,
      ),
    );
  }
}

class _MyBookingsText extends StatelessWidget {
  const _MyBookingsText();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'حجوزاتي',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        SizedBox(height: 6),
        Text(
          'شاهد مواعيدك الحالية والسابقة وتابع تفاصيلها',
          style: TextStyle(
            color: Color(0xFF64748B),
            fontSize: 13,
            fontWeight: FontWeight.w600,
            height: 1.45,
          ),
        ),
      ],
    );
  }
}

class _MyBookingsArrow extends StatelessWidget {
  const _MyBookingsArrow();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.10),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.arrow_forward_rounded,
        color: AppColors.primary,
        size: 22,
      ),
    );
  }
}
