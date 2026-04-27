import 'package:equatable/equatable.dart';
import 'package:seraj/features/booking/domain/entities/booking_entity.dart';

enum MyBookingsFilter { upcoming, previous }

sealed class MyBookingsState extends Equatable {
  const MyBookingsState();

  @override
  List<Object?> get props => [];
}

final class MyBookingsInitial extends MyBookingsState {
  const MyBookingsInitial();
}

final class MyBookingsLoading extends MyBookingsState {
  const MyBookingsLoading();
}

final class MyBookingsLoaded extends MyBookingsState {
  const MyBookingsLoaded({
    required this.allBookings,
    required this.selectedFilter,
    this.cancellingBookingId,
    this.successMessage,
    this.failureMessage,
  });

  final List<BookingEntity> allBookings;
  final MyBookingsFilter selectedFilter;
  final String? cancellingBookingId;
  final String? successMessage;
  final String? failureMessage;

  List<BookingEntity> get visibleBookings {
    return allBookings.where((booking) {
      final isUpcoming = _isUpcomingBooking(booking);

      if (selectedFilter == MyBookingsFilter.upcoming) {
        return isUpcoming;
      }

      return !isUpcoming;
    }).toList();
  }

  int get upcomingCount {
    return allBookings.where(_isUpcomingBooking).length;
  }

  int get previousCount {
    return allBookings.where((booking) {
      return !_isUpcomingBooking(booking);
    }).length;
  }

  MyBookingsLoaded copyWith({
    List<BookingEntity>? allBookings,
    MyBookingsFilter? selectedFilter,
    String? cancellingBookingId,
    String? successMessage,
    String? failureMessage,
  }) {
    return MyBookingsLoaded(
      allBookings: allBookings ?? this.allBookings,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      cancellingBookingId: cancellingBookingId,
      successMessage: successMessage,
      failureMessage: failureMessage,
    );
  }

  static bool _isUpcomingBooking(BookingEntity booking) {
    if (booking.status == BookingStatus.cancelled) {
      return false;
    }

    final dateParts = booking.date.split('-');
    final timeParts = booking.startTime.split(':');

    if (dateParts.length != 3 || timeParts.length != 2) {
      return false;
    }

    final dateTime = DateTime(
      int.parse(dateParts[0]),
      int.parse(dateParts[1]),
      int.parse(dateParts[2]),
      int.parse(timeParts[0]),
      int.parse(timeParts[1]),
    );

    return dateTime.isAfter(DateTime.now());
  }

  @override
  List<Object?> get props => [
    allBookings,
    selectedFilter,
    cancellingBookingId,
    successMessage,
    failureMessage,
  ];
}

final class MyBookingsFailure extends MyBookingsState {
  const MyBookingsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
