import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';
import 'package:seraj/features/doctor/presentation/cubit/doctor_home_state.dart';

import '../../../../app/di/injection.dart';
import '../../../../core/feedback/app_snackbar.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../cubit/doctor_home_cubit.dart';
import '../widgets/doctor_home_background.dart';
import '../widgets/doctor_home_hero_booking_card.dart';
import '../widgets/doctor_home_my_bookings_button.dart';
import '../widgets/doctor_home_stats_cluster.dart';
import '../widgets/doctor_home_top_bar.dart';

class DoctorHomePage extends StatelessWidget {
  const DoctorHomePage({super.key});

  static const routeName = 'doctor-home';
  static const routePath = '/doctor-home';

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<AuthCubit>()),
        BlocProvider(create: (_) => sl<DoctorHomeCubit>()..loadDashboard()),
      ],
      child: BlocListener<AuthCubit, AuthState>(
        listener: _authListener,
        child: const AppScaffold(
          body: DoctorHomeBackground(child: _DoctorHomeBody()),
        ),
      ),
    );
  }

  void _authListener(BuildContext context, AuthState state) {
    if (state is AuthUnauthenticated) {
      context.go(LoginPage.routePath);
      return;
    }

    if (state is AuthFailure) {
      AppSnackbar.showError(context, message: state.message);
    }
  }
}

class _DoctorHomeBody extends StatelessWidget {
  const _DoctorHomeBody();

  @override
  Widget build(BuildContext context) {
    final maxWidth = context.responsiveValue(
      mobile: double.infinity,
      tablet: 760.0,
      desktop: 980.0,
    );

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () {
          return context.read<DoctorHomeCubit>().loadDashboard();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: EdgeInsets.fromLTRB(
            context.responsiveValue(mobile: 18, tablet: 28, desktop: 34),
            context.responsiveValue(mobile: 18, tablet: 28, desktop: 34),
            context.responsiveValue(mobile: 18, tablet: 28, desktop: 34),
            context.responsiveValue(mobile: 28, tablet: 38, desktop: 46),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const DoctorHomeTopBar(),
                  SizedBox(
                    height: context.responsiveValue(
                      mobile: 34,
                      tablet: 44,
                      desktop: 54,
                    ),
                  ),
                  const DoctorHomeHeroBookingCard(),
                  const SizedBox(height: 22),
                  BlocBuilder<DoctorHomeCubit, DoctorHomeState>(
                    builder: (context, state) {
                      if (state is DoctorHomeLoaded) {
                        return DoctorHomeStatsCluster(
                          todayBookingsCount: state.todayBookingsCount,
                          totalBookingsCount: state.totalBookingsCount,
                        );
                      }

                      if (state is DoctorHomeFailure) {
                        return const DoctorHomeStatsCluster(
                          todayBookingsCount: 0,
                          totalBookingsCount: 0,
                        );
                      }

                      return const DoctorHomeStatsCluster(
                        todayBookingsCount: 0,
                        totalBookingsCount: 0,
                      );
                    },
                  ),
                  const SizedBox(height: 22),
                  const DoctorHomeMyBookingsButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
