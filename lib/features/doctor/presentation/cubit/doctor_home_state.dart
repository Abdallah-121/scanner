import 'package:equatable/equatable.dart';

sealed class DoctorHomeState extends Equatable {
  const DoctorHomeState();

  @override
  List<Object?> get props => [];
}

final class DoctorHomeInitial extends DoctorHomeState {
  const DoctorHomeInitial();
}

final class DoctorHomeLoading extends DoctorHomeState {
  const DoctorHomeLoading();
}

final class DoctorHomeLoaded extends DoctorHomeState {
  const DoctorHomeLoaded({
    required this.todayBookingsCount,
    required this.totalBookingsCount,
  });

  final int todayBookingsCount;
  final int totalBookingsCount;

  @override
  List<Object?> get props => [todayBookingsCount, totalBookingsCount];
}

final class DoctorHomeFailure extends DoctorHomeState {
  const DoctorHomeFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
