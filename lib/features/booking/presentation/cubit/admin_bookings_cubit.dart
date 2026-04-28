import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/booking_entity.dart';
import '../../domain/usecases/get_all_bookings_usecase.dart';

part 'admin_bookings_state.dart';

class AdminBookingsCubit extends Cubit<AdminBookingsState> {
  AdminBookingsCubit({required GetAllBookingsUseCase getAllBookingsUseCase})
    : _getAllBookingsUseCase = getAllBookingsUseCase,
      super(const AdminBookingsInitial());

  final GetAllBookingsUseCase _getAllBookingsUseCase;

  Future<void> getBookings() async {
    emit(const AdminBookingsLoading());

    try {
      final bookings = await _getAllBookingsUseCase();

      emit(
        AdminBookingsLoaded(
          allBookings: bookings,
          selectedFilter: AdminBookingsFilter.today,
        ),
      );
    } catch (_) {
      emit(const AdminBookingsFailure('تعذر تحميل الحجوزات'));
    }
  }

  void changeFilter(AdminBookingsFilter filter) {
    final currentState = state;

    if (currentState is! AdminBookingsLoaded) return;

    emit(currentState.copyWith(selectedFilter: filter));
  }
}
