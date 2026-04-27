import 'package:equatable/equatable.dart';
import 'package:seraj/features/booking/domain/entities/booking_entity.dart';

sealed class ScannerScheduleState extends Equatable {
  const ScannerScheduleState({required this.selectedDate});

  final DateTime selectedDate;

  @override
  List<Object?> get props => [selectedDate];
}

final class ScannerScheduleInitial extends ScannerScheduleState {
  ScannerScheduleInitial() : super(selectedDate: DateTime.now());
}

final class ScannerScheduleLoading extends ScannerScheduleState {
  const ScannerScheduleLoading({required super.selectedDate});
}

final class ScannerScheduleLoaded extends ScannerScheduleState {
  const ScannerScheduleLoaded({
    required super.selectedDate,
    required this.bookings,
    required this.slots,
    this.isBooking = false,
    this.selectedSlot,
    this.successMessage,
    this.failureMessage,
  });

  final List<BookingEntity> bookings;
  final List<TimeSlotItem> slots;
  final bool isBooking;
  final TimeSlotItem? selectedSlot;
  final String? successMessage;
  final String? failureMessage;

  ScannerScheduleLoaded copyWith({
    DateTime? selectedDate,
    List<BookingEntity>? bookings,
    List<TimeSlotItem>? slots,
    bool? isBooking,
    TimeSlotItem? selectedSlot,
    String? successMessage,
    String? failureMessage,
  }) {
    return ScannerScheduleLoaded(
      selectedDate: selectedDate ?? this.selectedDate,
      bookings: bookings ?? this.bookings,
      slots: slots ?? this.slots,
      isBooking: isBooking ?? this.isBooking,
      selectedSlot: selectedSlot,
      successMessage: successMessage,
      failureMessage: failureMessage,
    );
  }

  @override
  List<Object?> get props => [
    selectedDate,
    bookings,
    slots,
    isBooking,
    selectedSlot,
    successMessage,
    failureMessage,
  ];
}

final class ScannerScheduleFailure extends ScannerScheduleState {
  const ScannerScheduleFailure({
    required super.selectedDate,
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [selectedDate, message];
}

class TimeSlotItem extends Equatable {
  const TimeSlotItem({
    required this.startTime,
    required this.endTime,
    required this.isBooked,
  });

  final String startTime;
  final String endTime;
  final bool isBooked;

  String get label => '$startTime - $endTime';

  @override
  List<Object?> get props => [startTime, endTime, isBooked];
}
