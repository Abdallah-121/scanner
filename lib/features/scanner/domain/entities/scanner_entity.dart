import 'package:equatable/equatable.dart';

class ScannerEntity extends Equatable {
  const ScannerEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.isActive,
  });

  final String id;
  final String name;
  final String description;
  final bool isActive;

  @override
  List<Object?> get props => [id, name, description, isActive];
}
