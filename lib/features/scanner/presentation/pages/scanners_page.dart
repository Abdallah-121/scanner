import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injection.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../cubit/scanners_cubit.dart';
import '../widgets/scanners_body.dart';

class ScannersPage extends StatelessWidget {
  const ScannersPage({super.key});

  static const routeName = 'scanners';
  static const routePath = '/scanners';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ScannersCubit>()..getActiveScanners(),
      child: const AppScaffold(body: ScannersBody()),
    );
  }
}
