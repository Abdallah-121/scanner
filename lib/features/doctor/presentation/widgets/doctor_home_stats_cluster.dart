import 'package:flutter/material.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';

import '../../../../core/theme/app_colors.dart';

class DoctorHomeStatsCluster extends StatelessWidget {
  const DoctorHomeStatsCluster({
    super.key,
    required this.todayBookingsCount,
    required this.totalBookingsCount,
  });

  final int todayBookingsCount;
  final int totalBookingsCount;

  @override
  Widget build(BuildContext context) {
    final stats = [
      _DoctorStatViewModel(
        title: 'حجوزات اليوم',
        value: todayBookingsCount.toString(),
        icon: Icons.today_rounded,
        color: const Color(0xFF22C55E),
      ),
      _DoctorStatViewModel(
        title: 'إجمالي الحجوزات',
        value: totalBookingsCount.toString(),
        icon: Icons.analytics_rounded,
        color: AppColors.primary,
      ),
    ];

    if (context.isMobile) {
      return Row(
        children: [
          for (int index = 0; index < stats.length; index++) ...[
            Expanded(child: _GlassStatCard(stat: stats[index])),
            if (index != stats.length - 1) const SizedBox(width: 14),
          ],
        ],
      );
    }

    return Row(
      children: [
        for (int index = 0; index < stats.length; index++) ...[
          Expanded(child: _GlassStatCard(stat: stats[index])),
          if (index != stats.length - 1) const SizedBox(width: 16),
        ],
      ],
    );
  }
}

class _DoctorStatViewModel {
  const _DoctorStatViewModel({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;
}

class _GlassStatCard extends StatelessWidget {
  const _GlassStatCard({required this.stat});

  final _DoctorStatViewModel stat;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.responsiveValue(
        mobile: 154.0,
        tablet: 166.0,
        desktop: 176.0,
      ),
      padding: EdgeInsets.all(
        context.responsiveValue(mobile: 16, tablet: 20, desktop: 22),
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.86),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _StatIcon(icon: stat.icon, color: stat.color),
          const Spacer(),
          Text(
            stat.value,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: context.responsiveValue(
                mobile: 34,
                tablet: 40,
                desktop: 44,
              ),
              fontWeight: FontWeight.w900,
              height: 0.95,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            stat.title,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatIcon extends StatelessWidget {
  const _StatIcon({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }
}
