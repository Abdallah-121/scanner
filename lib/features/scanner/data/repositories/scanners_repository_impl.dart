import '../../domain/entities/scanner_entity.dart';
import '../../domain/repositories/scanners_repository.dart';
import '../datasources/scanners_remote_datasource.dart';

class ScannersRepositoryImpl implements ScannersRepository {
  const ScannersRepositoryImpl(this._remoteDataSource);

  final ScannersRemoteDataSource _remoteDataSource;

  @override
  Future<List<ScannerEntity>> getActiveScanners() {
    return _remoteDataSource.getActiveScanners();
  }

  @override
  Future<List<ScannerEntity>> getAllScanners() {
    return _remoteDataSource.getAllScanners();
  }

  @override
  Future<void> createScanner({
    required String name,
    required String description,
  }) {
    return _remoteDataSource.createScanner(
      name: name,
      description: description,
    );
  }

  @override
  Future<void> toggleScannerStatus({
    required String scannerId,
    required bool isActive,
  }) {
    return _remoteDataSource.toggleScannerStatus(
      scannerId: scannerId,
      isActive: isActive,
    );
  }
}
