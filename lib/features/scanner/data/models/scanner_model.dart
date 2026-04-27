import '../../domain/entities/scanner_entity.dart';

class ScannerModel extends ScannerEntity {
  const ScannerModel({
    required super.id,
    required super.name,
    required super.description,
    required super.isActive,
  });

  factory ScannerModel.fromMap({
    required String id,
    required Map<String, dynamic> map,
  }) {
    return ScannerModel(
      id: id,
      name: map['name'] as String? ?? '',
      description: map['description'] as String? ?? '',
      isActive: map['isActive'] as bool? ?? true,
    );
  }
}
