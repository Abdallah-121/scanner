import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/core/widgets/app_gap.dart';
import 'package:seraj/core/widgets/app_loader.dart';
import 'package:seraj/features/booking/presentation/cubit/admin_bookings_cubit.dart';
import 'admin_booking_card.dart';
import 'admin_bookings_filter_tabs.dart';
import 'admin_bookings_header.dart';
import 'bookings_empty_view.dart';
import 'bookings_error_view.dart';

class AdminBookingsBody extends StatelessWidget {
  const AdminBookingsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminBookingsCubit, AdminBookingsState>(
      builder: (context, state) {
        if (state is AdminBookingsLoading || state is AdminBookingsInitial) {
          return const AppLoader(message: 'جاري تحميل الحجوزات...');
        }

        if (state is AdminBookingsFailure) {
          return BookingsErrorView(
            message: state.message,
            onRetry: () {
              context.read<AdminBookingsCubit>().getBookings();
            },
          );
        }

        if (state is AdminBookingsLoaded) {
          final bookings = state.visibleBookings;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AdminBookingsHeader(),
                const AppGap.xxl(),
                AdminBookingsFilterTabs(state: state),
                const AppGap.xl(),
                if (bookings.isEmpty)
                  const BookingsEmptyView(
                    message: 'لا يوجد حجوزات ضمن هذا الفلتر',
                    subtitle: 'ستظهر الحجوزات هنا عند توفرها',
                  )
                else
                  Column(
                    children: [
                      for (final booking in bookings) ...[
                        AdminBookingCard(booking: booking),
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
