import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/core/theme/app_colors.dart';
import 'package:seraj/features/booking/presentation/cubit/admin_bookings_cubit.dart';

class AdminBookingsFilterTabs extends StatelessWidget {
  const AdminBookingsFilterTabs({super.key, required this.state});

  final AdminBookingsLoaded state;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(22),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _FilterTab(
              title: 'اليوم',
              count: state.countByFilter(AdminBookingsFilter.today),
              isSelected: state.selectedFilter == AdminBookingsFilter.today,
              onTap: () {
                context.read<AdminBookingsCubit>().changeFilter(
                  AdminBookingsFilter.today,
                );
              },
            ),
            _FilterTab(
              title: 'القادمة',
              count: state.countByFilter(AdminBookingsFilter.upcoming),
              isSelected: state.selectedFilter == AdminBookingsFilter.upcoming,
              onTap: () {
                context.read<AdminBookingsCubit>().changeFilter(
                  AdminBookingsFilter.upcoming,
                );
              },
            ),
            _FilterTab(
              title: 'السابقة',
              count: state.countByFilter(AdminBookingsFilter.previous),
              isSelected: state.selectedFilter == AdminBookingsFilter.previous,
              onTap: () {
                context.read<AdminBookingsCubit>().changeFilter(
                  AdminBookingsFilter.previous,
                );
              },
            ),
            _FilterTab(
              title: 'الملغية',
              count: state.countByFilter(AdminBookingsFilter.cancelled),
              isSelected: state.selectedFilter == AdminBookingsFilter.cancelled,
              onTap: () {
                context.read<AdminBookingsCubit>().changeFilter(
                  AdminBookingsFilter.cancelled,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterTab extends StatelessWidget {
  const _FilterTab({
    required this.title,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.surface : Colors.transparent,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(18)),
          child: Row(
            children: [
              Text(
                title,
                style: TextStyle(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.10)
                      : AppColors.border,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  count.toString(),
                  style: TextStyle(
                    color: isSelected ? AppColors.primary : AppColors.textMuted,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
