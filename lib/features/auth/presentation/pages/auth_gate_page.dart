import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:seraj/features/admin/presentation/pages/admin_home_page.dart';
import 'package:seraj/features/auth/presentation/cubit/auth_state.dart';
import 'package:seraj/features/doctor/presentation/pages/doctor_home_page.dart';

import '../../../../app/di/injection.dart';
import '../../../../core/widgets/app_loader.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../cubit/auth_cubit.dart';
import 'login_page.dart';

class AuthGatePage extends StatelessWidget {
  const AuthGatePage({super.key});

  static const routeName = 'auth-gate';
  static const routePath = '/';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthCubit>()..checkAuthStatus(),
      child: const _AuthGateView(),
    );
  }
}

class _AuthGateView extends StatelessWidget {
  const _AuthGateView();

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthUnauthenticated) {
            context.go(LoginPage.routePath);
            return;
          }

          if (state is AuthAuthenticated) {
            if (state.user.isAdmin) {
              context.go(AdminHomePage.routePath);
              return;
            }

            if (state.user.isDoctor) {
              context.go(DoctorHomePage.routePath);
              return;
            }
          }

          if (state is AuthFailure) {
            context.go(LoginPage.routePath);
          }
        },
        child: const Center(
          child: AppLoader(message: 'جاري التحقق من الحساب...'),
        ),
      ),
    );
  }
}
