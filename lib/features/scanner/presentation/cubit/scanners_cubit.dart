import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/features/scanner/presentation/cubit/scanners_state.dart';

import '../../domain/usecases/get_active_scanners_usecase.dart';

class ScannersCubit extends Cubit<ScannersState> {
  ScannersCubit({required GetActiveScannersUseCase getActiveScannersUseCase})
    : _getActiveScannersUseCase = getActiveScannersUseCase,
      super(const ScannersInitial());

  final GetActiveScannersUseCase _getActiveScannersUseCase;

  Future<void> getActiveScanners() async {
    emit(const ScannersLoading());

    try {
      final scanners = await _getActiveScannersUseCase();

      if (scanners.isEmpty) {
        emit(const ScannersEmpty());
        return;
      }

      emit(ScannersLoaded(scanners));
    } catch (error) {
      emit(const ScannersFailure('تعذر تحميل السكنرات، حاول مرة أخرى'));
    }
  }
}
