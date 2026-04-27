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
}
