import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/features/doctor/presentation/cubit/doctor_home_state.dart';

import '../../../booking/domain/entities/booking_entity.dart';
import '../../../booking/domain/usecases/get_my_bookings_usecase.dart';

class DoctorHomeCubit extends Cubit<DoctorHomeState> {
  DoctorHomeCubit({required GetMyBookingsUseCase getMyBookingsUseCase})
    : _getMyBookingsUseCase = getMyBookingsUseCase,
      super(const DoctorHomeInitial());

  final GetMyBookingsUseCase _getMyBookingsUseCase;

  Future<void> loadDashboard() async {
    emit(const DoctorHomeLoading());

    try {
      final bookings = await _getMyBookingsUseCase();

      final activeBookings = bookings.where((booking) {
        return booking.status == BookingStatus.booked;
      }).toList();

      final todayBookingsCount = activeBookings.where(_isToday).length;

      emit(
        DoctorHomeLoaded(
          todayBookingsCount: todayBookingsCount,
          totalBookingsCount: bookings.length,
        ),
      );
    } catch (_) {
      emit(const DoctorHomeFailure('تعذر تحميل بيانات الحجوزات'));
    }
  }

  bool _isToday(BookingEntity booking) {
    final parts = booking.date.split('-');

    if (parts.length != 3) return false;

    final bookingDate = DateTime(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );

    final now = DateTime.now();

    return bookingDate.year == now.year &&
        bookingDate.month == now.month &&
        bookingDate.day == now.day;
  }
}
