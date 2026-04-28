import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';
import 'package:seraj/features/auth/presentation/cubit/auth_state.dart';

import '../../../../core/feedback/app_snackbar.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/pages/login_page.dart';

class AdminHomeHeader extends StatelessWidget {
  const AdminHomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated) {
          context.go(LoginPage.routePath);
        }

        if (state is AuthFailure) {
          AppSnackbar.showError(context, message: state.message);
        }
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(
          context.responsiveValue(mobile: 22, tablet: 28, desktop: 32),
        ),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.secondary],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
          borderRadius: BorderRadius.circular(30),
          boxShadow: AppShadows.medium,
        ),
        child: Row(
          children: [
            Container(
              width: context.responsiveValue(
                mobile: 68,
                tablet: 78,
                desktop: 84,
              ),
              height: context.responsiveValue(
                mobile: 68,
                tablet: 78,
                desktop: 84,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
              ),
              child: const Icon(
                Icons.admin_panel_settings_outlined,
                color: Colors.white,
                size: 42,
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'لوحة الإدارة',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: context.responsiveValue(
                        mobile: 26,
                        tablet: 31,
                        desktop: 34,
                      ),
                      fontWeight: FontWeight.w900,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'إدارة السكنرات، الحجوزات، والإشعارات من مكان واحد',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.88),
                      fontSize: context.responsiveValue(
                        mobile: 14,
                        tablet: 15,
                        desktop: 16,
                      ),
                      fontWeight: FontWeight.w600,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            const _AdminLogoutButton(),
          ],
        ),
      ),
    );
  }
}

class _AdminLogoutButton extends StatelessWidget {
  const _AdminLogoutButton();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return Material(
          color: Colors.white.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            onTap: isLoading
                ? null
                : () {
                    context.read<AuthCubit>().logout();
                  },
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(
              width: 48,
              height: 48,
              child: isLoading
                  ? const Padding(
                      padding: EdgeInsets.all(13),
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(
                      Icons.logout_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
            ),
          ),
        );
      },
    );
  }
}
