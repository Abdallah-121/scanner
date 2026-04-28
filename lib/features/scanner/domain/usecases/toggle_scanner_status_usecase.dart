import '../repositories/scanners_repository.dart';

class ToggleScannerStatusUseCase {
  const ToggleScannerStatusUseCase(this._repository);

  final ScannersRepository _repository;

  Future<void> call({required String scannerId, required bool isActive}) {
    return _repository.toggleScannerStatus(
      scannerId: scannerId,
      isActive: isActive,
    );
  }
}
