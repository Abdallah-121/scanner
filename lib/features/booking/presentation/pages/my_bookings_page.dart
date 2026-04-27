import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/features/booking/presentation/widgets/my_bookings_body.dart';

import '../../../../app/di/injection.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../cubit/my_bookings_cubit.dart';

class MyBookingsPage extends StatelessWidget {
  const MyBookingsPage({super.key});

  static const routeName = 'my-bookings';
  static const routePath = '/my-bookings';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<MyBookingsCubit>()..getMyBookings(),
      child: const AppScaffold(body: MyBookingsBody()),
    );
  }
}
