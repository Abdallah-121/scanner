import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injection.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../cubit/manage_scanners_cubit.dart';
import '../widgets/manage_scanners_body.dart';

class ManageScannersPage extends StatelessWidget {
  const ManageScannersPage({super.key});

  static const routeName = 'manage-scanners';
  static const routePath = '/manage-scanners';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ManageScannersCubit>()..getScanners(),
      child: const AppScaffold(body: ManageScannersBody()),
    );
  }
}
