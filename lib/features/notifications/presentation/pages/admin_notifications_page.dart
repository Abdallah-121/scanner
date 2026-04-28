import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injection.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../cubit/admin_notifications_cubit.dart';
import '../widgets/admin_notifications_body.dart';

class AdminNotificationsPage extends StatelessWidget {
  const AdminNotificationsPage({super.key});

  static const routeName = 'admin-notifications';
  static const routePath = '/admin-notifications';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AdminNotificationsCubit>()..getNotifications(),
      child: const AppScaffold(body: AdminNotificationsBody()),
    );
  }
}
