part of 'admin_bookings_cubit.dart';

enum AdminBookingsFilter { today, upcoming, previous, cancelled }

sealed class AdminBookingsState extends Equatable {
  const AdminBookingsState();

  @override
  List<Object?> get props => [];
}

final class AdminBookingsInitial extends AdminBookingsState {
  const AdminBookingsInitial();
}

final class AdminBookingsLoading extends AdminBookingsState {
  const AdminBookingsLoading();
}

final class AdminBookingsFailure extends AdminBookingsState {
  const AdminBookingsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class AdminBookingsLoaded extends AdminBookingsState {
  const AdminBookingsLoaded({
    required this.allBookings,
    required this.selectedFilter,
  });

  final List<BookingEntity> allBookings;
  final AdminBookingsFilter selectedFilter;

  List<BookingEntity> get visibleBookings {
    return allBookings.where((booking) {
      return switch (selectedFilter) {
        AdminBookingsFilter.today => _isToday(booking),
        AdminBookingsFilter.upcoming => _isUpcoming(booking),
        AdminBookingsFilter.previous => _isPrevious(booking),
        AdminBookingsFilter.cancelled =>
          booking.status == BookingStatus.cancelled,
      };
    }).toList();
  }

  int countByFilter(AdminBookingsFilter filter) {
    return allBookings.where((booking) {
      return switch (filter) {
        AdminBookingsFilter.today => _isToday(booking),
        AdminBookingsFilter.upcoming => _isUpcoming(booking),
        AdminBookingsFilter.previous => _isPrevious(booking),
        AdminBookingsFilter.cancelled =>
          booking.status == BookingStatus.cancelled,
      };
    }).length;
  }

  AdminBookingsLoaded copyWith({
    List<BookingEntity>? allBookings,
    AdminBookingsFilter? selectedFilter,
  }) {
    return AdminBookingsLoaded(
      allBookings: allBookings ?? this.allBookings,
      selectedFilter: selectedFilter ?? this.selectedFilter,
    );
  }

  bool _isToday(BookingEntity booking) {
    if (booking.status == BookingStatus.cancelled) return false;

    final now = DateTime.now();
    final bookingDate = _parseBookingDateTime(booking);

    return bookingDate.year == now.year &&
        bookingDate.month == now.month &&
        bookingDate.day == now.day;
  }

  bool _isUpcoming(BookingEntity booking) {
    if (booking.status == BookingStatus.cancelled) return false;

    return _parseBookingDateTime(booking).isAfter(DateTime.now());
  }

  bool _isPrevious(BookingEntity booking) {
    if (booking.status == BookingStatus.cancelled) return false;

    return _parseBookingDateTime(booking).isBefore(DateTime.now());
  }

  DateTime _parseBookingDateTime(BookingEntity booking) {
    final dateParts = booking.date.split('-');
    final timeParts = booking.startTime.split(':');

    if (dateParts.length != 3 || timeParts.length != 2) {
      return DateTime.fromMillisecondsSinceEpoch(0);
    }

    return DateTime(
      int.parse(dateParts[0]),
      int.parse(dateParts[1]),
      int.parse(dateParts[2]),
      int.parse(timeParts[0]),
      int.parse(timeParts[1]),
    );
  }

  @override
  List<Object?> get props => [allBookings, selectedFilter];
}
