import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/features/booking/presentation/cubit/scanner_schedule_state.dart';
import 'package:seraj/features/scanner/domain/entities/scanner_entity.dart';

import '../../../../core/feedback/app_snackbar.dart';
import '../../../../core/widgets/app_gap.dart';
import '../../../../core/widgets/app_loader.dart';
import '../cubit/scanner_schedule_cubit.dart';
import 'scanner_schedule_header.dart';
import 'schedule_date_selector.dart';
import 'time_slots_grid.dart';

class ScannerScheduleBody extends StatelessWidget {
  const ScannerScheduleBody({super.key, required this.scanner});

  final ScannerEntity scanner;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ScannerScheduleCubit, ScannerScheduleState>(
      listenWhen: (previous, current) {
        return current is ScannerScheduleLoaded &&
            (current.successMessage != null || current.failureMessage != null);
      },
      listener: (context, state) {
        if (state is! ScannerScheduleLoaded) return;

        if (state.successMessage != null) {
          AppSnackbar.showSuccess(context, message: state.successMessage!);
        }

        if (state.failureMessage != null) {
          AppSnackbar.showError(context, message: state.failureMessage!);
        }
      },
      builder: (context, state) {
        if (state is ScannerScheduleLoading ||
            state is ScannerScheduleInitial) {
          return const AppLoader(message: 'جاري تحميل المواعيد...');
        }

        if (state is ScannerScheduleFailure) {
          return Center(child: Text(state.message));
        }

        if (state is ScannerScheduleLoaded) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ScannerScheduleHeader(scanner: scanner),
                const AppGap.xxl(),
                ScheduleDateSelector(
                  selectedDate: state.selectedDate,
                  onDateChanged: (date) {
                    context.read<ScannerScheduleCubit>().loadSchedule(
                      scannerId: scanner.id,
                      date: date,
                    );
                  },
                ),
                const AppGap.xxl(),
                TimeSlotsGrid(scanner: scanner, state: state),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
