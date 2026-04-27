import '../entities/scanner_entity.dart';
import '../repositories/scanners_repository.dart';

class GetActiveScannersUseCase {
  const GetActiveScannersUseCase(this._repository);

  final ScannersRepository _repository;

  Future<List<ScannerEntity>> call() {
    return _repository.getActiveScanners();
  }
}
