import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';

class DoctorHomeTopBar extends StatelessWidget {
  const DoctorHomeTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _DoctorAvatarMark(),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'SERAJ DOCTOR',
                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'أهلاً دكتور',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: context.responsiveValue(
                    mobile: 28,
                    tablet: 34,
                    desktop: 38,
                  ),
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
            ],
          ),
        ),
        const _LogoutControl(),
      ],
    );
  }
}

class _DoctorAvatarMark extends StatelessWidget {
  const _DoctorAvatarMark();

  @override
  Widget build(BuildContext context) {
    final size = context.responsiveValue(
      mobile: 62.0,
      tablet: 68.0,
      desktop: 74.0,
    );

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.90),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E293B).withValues(alpha: 0.08),
            blurRadius: 30,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.10),
              shape: BoxShape.circle,
            ),
          ),
          const Icon(
            Icons.medical_services_rounded,
            color: AppColors.primary,
            size: 31,
          ),
        ],
      ),
    );
  }
}

class _LogoutControl extends StatelessWidget {
  const _LogoutControl();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      buildWhen: (previous, current) {
        final wasLoading = previous is AuthLoading;
        final isLoading = current is AuthLoading;
        return wasLoading != isLoading;
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return Material(
          color: Colors.white.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(22),
          child: InkWell(
            onTap: isLoading ? null : context.read<AuthCubit>().logout,
            borderRadius: BorderRadius.circular(22),
            child: Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.white),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 22,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: isLoading
                    ? const Padding(
                        key: ValueKey('logout-loading'),
                        padding: EdgeInsets.all(15),
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: AppColors.error,
                        ),
                      )
                    : const Icon(
                        key: ValueKey('logout-icon'),
                        Icons.logout_rounded,
                        color: AppColors.error,
                        size: 22,
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}
