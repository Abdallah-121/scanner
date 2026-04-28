import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injection.dart';
import '../../../../core/widgets/app_gap.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../widgets/admin_home_header.dart';
import '../widgets/admin_quick_actions.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  static const routeName = 'admin-home';
  static const routePath = '/admin-home';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthCubit>(),
      child: const AppScaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [AdminHomeHeader(), AppGap.xxl(), AdminQuickActions()],
          ),
        ),
      ),
    );
  }
}
