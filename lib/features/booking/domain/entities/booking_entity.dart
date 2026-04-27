import 'package:equatable/equatable.dart';

class BookingEntity extends Equatable {
  const BookingEntity({
    required this.id,
    required this.scannerId,
    required this.scannerName,
    required this.doctorId,
    required this.doctorName,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.status,
  });

  final String id;
  final String scannerId;
  final String scannerName;
  final String doctorId;
  final String doctorName;
  final String date;
  final String startTime;
  final String endTime;
  final BookingStatus status;

  @override
  List<Object?> get props => [
    id,
    scannerId,
    scannerName,
    doctorId,
    doctorName,
    date,
    startTime,
    endTime,
    status,
  ];
}

enum BookingStatus { booked, cancelled }
