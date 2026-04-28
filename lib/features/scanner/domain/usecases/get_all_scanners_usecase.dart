import '../entities/scanner_entity.dart';
import '../repositories/scanners_repository.dart';

class GetAllScannersUseCase {
  const GetAllScannersUseCase(this._repository);

  final ScannersRepository _repository;

  Future<List<ScannerEntity>> call() {
    return _repository.getAllScanners();
  }
}
