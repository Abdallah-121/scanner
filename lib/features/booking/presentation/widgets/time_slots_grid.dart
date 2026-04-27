import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';
import 'package:seraj/features/booking/presentation/cubit/scanner_schedule_state.dart';
import 'package:seraj/features/scanner/domain/entities/scanner_entity.dart';

import '../../../../core/theme/app_colors.dart';
import '../cubit/scanner_schedule_cubit.dart';
import 'booking_confirmation_sheet.dart';
import 'time_slot_card.dart';

class TimeSlotsGrid extends StatelessWidget {
  const TimeSlotsGrid({super.key, required this.scanner, required this.state});

  final ScannerEntity scanner;
  final ScannerScheduleLoaded state;

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = context
        .responsiveValue(mobile: 2, tablet: 3, desktop: 4)
        .toInt();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'المواعيد المتاحة',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 21,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'اختر ساعة مناسبة لحجز السكنر',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 18),
        GridView.builder(
          itemCount: state.slots.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: context.responsiveValue(
              mobile: 0.92,
              tablet: 1.05,
              desktop: 1.08,
            ),
          ),
          itemBuilder: (context, index) {
            final slot = state.slots[index];

            return TimeSlotCard(
              slot: slot,
              isLoading: state.isBooking && state.selectedSlot == slot,
              onTap: slot.isBooked
                  ? null
                  : () {
                      BookingConfirmationSheet.show(
                        context,
                        scannerName: scanner.name,
                        date: state.selectedDate,
                        slot: slot,
                        onConfirm: () {
                          context.read<ScannerScheduleCubit>().createBooking(
                            scannerId: scanner.id,
                            scannerName: scanner.name,
                            date: state.selectedDate,
                            slot: slot,
                          );
                        },
                      );
                    },
            );
          },
        ),
      ],
    );
  }
}
