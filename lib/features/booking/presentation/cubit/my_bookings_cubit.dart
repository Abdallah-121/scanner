import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/features/booking/presentation/cubit/my_bookings_state.dart';

import '../../domain/usecases/cancel_booking_usecase.dart';
import '../../domain/usecases/get_my_bookings_usecase.dart';

class MyBookingsCubit extends Cubit<MyBookingsState> {
  MyBookingsCubit({
    required GetMyBookingsUseCase getMyBookingsUseCase,
    required CancelBookingUseCase cancelBookingUseCase,
  }) : _getMyBookingsUseCase = getMyBookingsUseCase,
       _cancelBookingUseCase = cancelBookingUseCase,
       super(const MyBookingsInitial());

  final GetMyBookingsUseCase _getMyBookingsUseCase;
  final CancelBookingUseCase _cancelBookingUseCase;

  Future<void> getMyBookings() async {
    emit(const MyBookingsLoading());

    try {
      final bookings = await _getMyBookingsUseCase();

      emit(
        MyBookingsLoaded(
          allBookings: bookings,
          selectedFilter: MyBookingsFilter.upcoming,
        ),
      );
    } catch (_) {
      emit(const MyBookingsFailure('تعذر تحميل حجوزاتك، حاول مرة أخرى'));
    }
  }

  void changeFilter(MyBookingsFilter filter) {
    final currentState = state;

    if (currentState is! MyBookingsLoaded) return;

    emit(
      currentState.copyWith(
        selectedFilter: filter,
        successMessage: null,
        failureMessage: null,
      ),
    );
  }

  Future<void> cancelBooking(String bookingId) async {
    final currentState = state;

    if (currentState is! MyBookingsLoaded) return;

    emit(
      currentState.copyWith(
        cancellingBookingId: bookingId,
        successMessage: null,
        failureMessage: null,
      ),
    );

    try {
      await _cancelBookingUseCase(bookingId: bookingId);

      final bookings = await _getMyBookingsUseCase();

      emit(
        MyBookingsLoaded(
          allBookings: bookings,
          selectedFilter: currentState.selectedFilter,
          successMessage: 'تم إلغاء الحجز بنجاح',
        ),
      );
    } catch (_) {
      emit(
        currentState.copyWith(
          cancellingBookingId: null,
          failureMessage: 'تعذر إلغاء الحجز، حاول مرة أخرى',
        ),
      );
    }
  }
}
