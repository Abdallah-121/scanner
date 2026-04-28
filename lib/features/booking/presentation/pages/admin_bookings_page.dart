import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/features/booking/presentation/widgets/Admin_booking_widgets/admin_bookings_body.dart';

import '../../../../app/di/injection.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../cubit/admin_bookings_cubit.dart';

class AdminBookingsPage extends StatelessWidget {
  const AdminBookingsPage({super.key});

  static const routeName = 'admin-bookings';
  static const routePath = '/admin-bookings';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AdminBookingsCubit>()..getBookings(),
      child: const AppScaffold(body: AdminBookingsBody()),
    );
  }
}
