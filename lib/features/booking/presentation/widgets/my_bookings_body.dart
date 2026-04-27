import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/features/booking/presentation/cubit/my_bookings_state.dart';

import '../../../../core/feedback/app_snackbar.dart';
import '../../../../core/widgets/app_gap.dart';
import '../../../../core/widgets/app_loader.dart';
import '../cubit/my_bookings_cubit.dart';
import 'booking_card.dart';
import 'cancel_booking_dialog.dart' show CancelBookingDialog;
import 'my_bookings_empty_view.dart';
import 'my_bookings_error_view.dart';
import 'my_bookings_filter_tabs.dart';
import 'my_bookings_header.dart';

class MyBookingsBody extends StatelessWidget {
  const MyBookingsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MyBookingsCubit, MyBookingsState>(
      listenWhen: (previous, current) {
        return current is MyBookingsLoaded &&
            (current.successMessage != null || current.failureMessage != null);
      },
      listener: (context, state) {
        if (state is! MyBookingsLoaded) return;

        if (state.successMessage != null) {
          AppSnackbar.showSuccess(context, message: state.successMessage!);
        }

        if (state.failureMessage != null) {
          AppSnackbar.showError(context, message: state.failureMessage!);
        }
      },
      builder: (context, state) {
        if (state is MyBookingsLoading || state is MyBookingsInitial) {
          return const AppLoader(message: 'جاري تحميل حجوزاتك...');
        }

        if (state is MyBookingsFailure) {
          return MyBookingsErrorView(
            message: state.message,
            onRetry: () {
              context.read<MyBookingsCubit>().getMyBookings();
            },
          );
        }

        if (state is MyBookingsLoaded) {
          final bookings = state.visibleBookings;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const MyBookingsHeader(),
                const AppGap.xxl(),
                MyBookingsFilterTabs(state: state),
                const AppGap.xl(),
                if (bookings.isEmpty)
                  MyBookingsEmptyView(filter: state.selectedFilter)
                else
                  Column(
                    children: [
                      for (final booking in bookings) ...[
                        BookingCard(
                          booking: booking,
                          isCancelling: state.cancellingBookingId == booking.id,
                          onCancel: () {
                            CancelBookingDialog.show(
                              context,
                              booking: booking,
                              onConfirm: () {
                                context.read<MyBookingsCubit>().cancelBooking(
                                  booking.id,
                                );
                              },
                            );
                          },
                        ),
                        const AppGap.lg(),
                      ],
                    ],
                  ),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
