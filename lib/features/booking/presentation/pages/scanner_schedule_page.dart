import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/features/scanner/domain/entities/scanner_entity.dart';

import '../../../../app/di/injection.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../cubit/scanner_schedule_cubit.dart';
import '../widgets/scanner_schedule_body.dart';

class ScannerSchedulePage extends StatelessWidget {
  const ScannerSchedulePage({super.key, required this.scanner});

  static const routeName = 'scanner-schedule';
  static const routePath = '/scanner-schedule';

  final ScannerEntity scanner;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<ScannerScheduleCubit>()..loadSchedule(scannerId: scanner.id),
      child: AppScaffold(body: ScannerScheduleBody(scanner: scanner)),
    );
  }
}
