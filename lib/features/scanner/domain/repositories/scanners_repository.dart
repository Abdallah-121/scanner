import '../entities/scanner_entity.dart';

abstract class ScannersRepository {
  Future<List<ScannerEntity>> getActiveScanners();
}
