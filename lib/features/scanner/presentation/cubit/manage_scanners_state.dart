import 'package:equatable/equatable.dart';
import 'package:seraj/features/scanner/domain/entities/scanner_entity.dart';

sealed class ManageScannersState extends Equatable {
  const ManageScannersState();

  @override
  List<Object?> get props => [];
}

final class ManageScannersInitial extends ManageScannersState {
  const ManageScannersInitial();
}

final class ManageScannersLoading extends ManageScannersState {
  const ManageScannersLoading();
}

final class ManageScannersLoaded extends ManageScannersState {
  const ManageScannersLoaded({
    required this.scanners,
    this.isSubmitting = false,
    this.updatingScannerId,
    this.successMessage,
    this.failureMessage,
  });

  final List<ScannerEntity> scanners;
  final bool isSubmitting;
  final String? updatingScannerId;
  final String? successMessage;
  final String? failureMessage;

  ManageScannersLoaded copyWith({
    List<ScannerEntity>? scanners,
    bool? isSubmitting,
    String? updatingScannerId,
    String? successMessage,
    String? failureMessage,
  }) {
    return ManageScannersLoaded(
      scanners: scanners ?? this.scanners,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      updatingScannerId: updatingScannerId,
      successMessage: successMessage,
      failureMessage: failureMessage,
    );
  }

  @override
  List<Object?> get props => [
    scanners,
    isSubmitting,
    updatingScannerId,
    successMessage,
    failureMessage,
  ];
}

final class ManageScannersFailure extends ManageScannersState {
  const ManageScannersFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
