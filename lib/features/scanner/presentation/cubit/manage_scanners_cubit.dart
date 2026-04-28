import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/features/scanner/presentation/cubit/manage_scanners_state.dart';

import '../../domain/entities/scanner_entity.dart';
import '../../domain/usecases/create_scanner_usecase.dart';
import '../../domain/usecases/get_all_scanners_usecase.dart';
import '../../domain/usecases/toggle_scanner_status_usecase.dart';

class ManageScannersCubit extends Cubit<ManageScannersState> {
  ManageScannersCubit({
    required GetAllScannersUseCase getAllScannersUseCase,
    required CreateScannerUseCase createScannerUseCase,
    required ToggleScannerStatusUseCase toggleScannerStatusUseCase,
  }) : _getAllScannersUseCase = getAllScannersUseCase,
       _createScannerUseCase = createScannerUseCase,
       _toggleScannerStatusUseCase = toggleScannerStatusUseCase,
       super(const ManageScannersInitial());

  final GetAllScannersUseCase _getAllScannersUseCase;
  final CreateScannerUseCase _createScannerUseCase;
  final ToggleScannerStatusUseCase _toggleScannerStatusUseCase;

  Future<void> getScanners() async {
    emit(const ManageScannersLoading());

    try {
      final scanners = await _getAllScannersUseCase();

      emit(ManageScannersLoaded(scanners: scanners));
    } catch (_) {
      emit(const ManageScannersFailure('تعذر تحميل السكنرات'));
    }
  }

  Future<void> createScanner({
    required String name,
    required String description,
  }) async {
    final currentState = state;

    if (currentState is! ManageScannersLoaded) return;

    emit(
      currentState.copyWith(
        isSubmitting: true,
        successMessage: null,
        failureMessage: null,
      ),
    );

    try {
      await _createScannerUseCase(name: name, description: description);

      final scanners = await _getAllScannersUseCase();

      emit(
        ManageScannersLoaded(
          scanners: scanners,
          successMessage: 'تمت إضافة السكنر بنجاح',
        ),
      );
    } catch (_) {
      emit(
        currentState.copyWith(
          isSubmitting: false,
          failureMessage: 'تعذر إضافة السكنر',
        ),
      );
    }
  }

  Future<void> toggleScannerStatus({required ScannerEntity scanner}) async {
    final currentState = state;

    if (currentState is! ManageScannersLoaded) return;

    emit(
      currentState.copyWith(
        updatingScannerId: scanner.id,
        successMessage: null,
        failureMessage: null,
      ),
    );

    try {
      await _toggleScannerStatusUseCase(
        scannerId: scanner.id,
        isActive: !scanner.isActive,
      );

      final scanners = await _getAllScannersUseCase();

      emit(
        ManageScannersLoaded(
          scanners: scanners,
          successMessage: scanner.isActive
              ? 'تم تعطيل السكنر'
              : 'تم تفعيل السكنر',
        ),
      );
    } catch (_) {
      emit(
        currentState.copyWith(
          updatingScannerId: null,
          failureMessage: 'تعذر تعديل حالة السكنر',
        ),
      );
    }
  }
}
