import '../repositories/scanners_repository.dart';

class CreateScannerUseCase {
  const CreateScannerUseCase(this._repository);

  final ScannersRepository _repository;

  Future<void> call({required String name, required String description}) {
    return _repository.createScanner(name: name, description: description);
  }
}
