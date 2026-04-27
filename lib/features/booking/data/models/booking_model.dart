import '../../domain/entities/booking_entity.dart';

class BookingModel extends BookingEntity {
  const BookingModel({
    required super.id,
    required super.scannerId,
    required super.scannerName,
    required super.doctorId,
    required super.doctorName,
    required super.date,
    required super.startTime,
    required super.endTime,
    required super.status,
  });

  factory BookingModel.fromMap({
    required String id,
    required Map<String, dynamic> map,
  }) {
    return BookingModel(
      id: id,
      scannerId: map['scannerId'] as String? ?? '',
      scannerName: map['scannerName'] as String? ?? '',
      doctorId: map['doctorId'] as String? ?? '',
      doctorName: map['doctorName'] as String? ?? '',
      date: map['date'] as String? ?? '',
      startTime: map['startTime'] as String? ?? '',
      endTime: map['endTime'] as String? ?? '',
      status: _statusFromString(map['status'] as String?),
    );
  }

  static BookingStatus _statusFromString(String? value) {
    switch (value) {
      case 'booked':
        return BookingStatus.booked;
      case 'cancelled':
        return BookingStatus.cancelled;
      default:
        return BookingStatus.booked;
    }
  }
}
