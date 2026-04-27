import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:seraj/features/booking/presentation/cubit/scanner_schedule_state.dart';

import '../../domain/entities/booking_entity.dart';
import '../../domain/usecases/create_booking_usecase.dart';
import '../../domain/usecases/get_scanner_booked_slots_usecase.dart';

class ScannerScheduleCubit extends Cubit<ScannerScheduleState> {
  ScannerScheduleCubit({
    required GetScannerBookedSlotsUseCase getScannerBookedSlotsUseCase,
    required CreateBookingUseCase createBookingUseCase,
  }) : _getScannerBookedSlotsUseCase = getScannerBookedSlotsUseCase,
       _createBookingUseCase = createBookingUseCase,
       super(ScannerScheduleInitial());

  final GetScannerBookedSlotsUseCase _getScannerBookedSlotsUseCase;
  final CreateBookingUseCase _createBookingUseCase;

  final DateFormat _dateFormatter = DateFormat('yyyy-MM-dd');

  Future<void> loadSchedule({required String scannerId, DateTime? date}) async {
    final selectedDate = date ?? DateTime.now();

    emit(ScannerScheduleLoading(selectedDate: selectedDate));

    try {
      final bookings = await _getScannerBookedSlotsUseCase(
        scannerId: scannerId,
        date: _dateFormatter.format(selectedDate),
      );

      emit(
        ScannerScheduleLoaded(
          selectedDate: selectedDate,
          bookings: bookings,
          slots: _buildSlots(bookings),
        ),
      );
    } catch (_) {
      emit(
        ScannerScheduleFailure(
          selectedDate: selectedDate,
          message: 'تعذر تحميل مواعيد السكنر',
        ),
      );
    }
  }

  Future<void> createBooking({
    required String scannerId,
    required String scannerName,
    required DateTime date,
    required TimeSlotItem slot,
  }) async {
    if (state is! ScannerScheduleLoaded) return;

    final currentState = state as ScannerScheduleLoaded;

    emit(
      currentState.copyWith(
        isBooking: true,
        selectedSlot: slot,
        successMessage: null,
        failureMessage: null,
      ),
    );

    try {
      await _createBookingUseCase(
        scannerId: scannerId,
        scannerName: scannerName,
        date: _dateFormatter.format(date),
        startTime: slot.startTime,
        endTime: slot.endTime,
      );

      final bookings = await _getScannerBookedSlotsUseCase(
        scannerId: scannerId,
        date: _dateFormatter.format(date),
      );

      emit(
        ScannerScheduleLoaded(
          selectedDate: date,
          bookings: bookings,
          slots: _buildSlots(bookings),
          successMessage: 'تم حجز الموعد بنجاح',
        ),
      );
    } catch (error) {
      emit(
        currentState.copyWith(
          isBooking: false,
          failureMessage: error.toString().contains('already booked')
              ? 'هذا الموعد محجوز مسبقاً'
              : 'تعذر حجز الموعد، حاول مرة أخرى',
        ),
      );
    }
  }

  List<TimeSlotItem> _buildSlots(List<BookingEntity> bookings) {
    final bookedStartTimes = bookings.map((booking) {
      return booking.startTime;
    }).toSet();

    return List.generate(9, (index) {
      final hour = 12 + index;
      final nextHour = hour + 1;

      final startTime = '${hour.toString().padLeft(2, '0')}:00';
      final endTime = '${nextHour.toString().padLeft(2, '0')}:00';

      return TimeSlotItem(
        startTime: startTime,
        endTime: endTime,
        isBooked: bookedStartTimes.contains(startTime),
      );
    });
  }
}
