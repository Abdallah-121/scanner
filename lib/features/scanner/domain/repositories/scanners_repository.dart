import '../entities/scanner_entity.dart';

abstract class ScannersRepository {
  Future<List<ScannerEntity>> getActiveScanners();

  Future<List<ScannerEntity>> getAllScanners();

  Future<void> createScanner({
    required String name,
    required String description,
  });

  Future<void> toggleScannerStatus({
    required String scannerId,
    required bool isActive,
  });
}
