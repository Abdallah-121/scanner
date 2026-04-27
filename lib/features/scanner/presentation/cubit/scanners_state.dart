import 'package:equatable/equatable.dart';
import 'package:seraj/features/scanner/domain/entities/scanner_entity.dart';

sealed class ScannersState extends Equatable {
  const ScannersState();

  @override
  List<Object?> get props => [];
}

final class ScannersInitial extends ScannersState {
  const ScannersInitial();
}

final class ScannersLoading extends ScannersState {
  const ScannersLoading();
}

final class ScannersLoaded extends ScannersState {
  const ScannersLoaded(this.scanners);

  final List<ScannerEntity> scanners;

  @override
  List<Object?> get props => [scanners];
}

final class ScannersEmpty extends ScannersState {
  const ScannersEmpty();
}

final class ScannersFailure extends ScannersState {
  const ScannersFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
