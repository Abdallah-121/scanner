import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';
import 'package:seraj/features/admin/presentation/pages/admin_home_page.dart';
import 'package:seraj/features/auth/presentation/cubit/auth_state.dart';
import 'package:seraj/features/doctor/presentation/pages/doctor_home_page.dart';

import '../../../../app/di/injection.dart';
import '../../../../core/feedback/app_snackbar.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_gap.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../cubit/auth_cubit.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  static const routeName = 'login';
  static const routePath = '/login';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthCubit>(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    context.read<AuthCubit>().login(
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      usePagePadding: true,
      body: BlocConsumer<AuthCubit, AuthState>(
        listenWhen: (previous, current) {
          return current is AuthFailure || current is AuthAuthenticated;
        },
        listener: (context, state) {
          if (state is AuthFailure) {
            AppSnackbar.showError(context, message: state.message);
          }

          if (state is AuthAuthenticated) {
            AppSnackbar.showSuccess(context, message: 'تم تسجيل الدخول بنجاح');

            if (state.user.isAdmin) {
              context.go(AdminHomePage.routePath);
              return;
            }

            if (state.user.isDoctor) {
              context.go(DoctorHomePage.routePath);
              return;
            }
          }
        },
        buildWhen: (previous, current) {
          return current is AuthInitial ||
              current is AuthLoading ||
              current is AuthFailure ||
              current is AuthUnauthenticated;
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return Center(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: context.responsiveValue(
                    mobile: 460,
                    tablet: 520,
                    desktop: 560,
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.all(
                    context.responsiveValue(
                      mobile: 24,
                      tablet: 32,
                      desktop: 36,
                    ),
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(
                      context.responsiveValue(
                        mobile: 24,
                        tablet: 30,
                        desktop: 32,
                      ),
                    ),
                    boxShadow: AppShadows.soft,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const _LoginHeader(),
                        const AppGap.xxl(),
                        AppTextField(
                          controller: _emailController,
                          labelText: 'البريد الإلكتروني',
                          hintText: 'doctor@example.com',
                          prefixIcon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          validator: (value) {
                            final email = value?.trim() ?? '';

                            if (email.isEmpty) {
                              return 'أدخل البريد الإلكتروني';
                            }

                            if (!email.contains('@')) {
                              return 'البريد الإلكتروني غير صالح';
                            }

                            return null;
                          },
                        ),
                        const AppGap.lg(),
                        AppTextField(
                          controller: _passwordController,
                          labelText: 'كلمة المرور',
                          hintText: '••••••••',
                          prefixIcon: Icons.lock_outline,
                          obscureText: true,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _onLoginPressed(),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'أدخل كلمة المرور';
                            }

                            if (value.length < 6) {
                              return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                            }

                            return null;
                          },
                        ),
                        const AppGap.xl(),
                        AppButton(
                          text: 'تسجيل الدخول',
                          icon: Icons.login_rounded,
                          isLoading: isLoading,
                          onPressed: isLoading ? null : _onLoginPressed,
                        ),
                        const AppGap.lg(),
                        TextButton(
                          onPressed: isLoading
                              ? null
                              : () {
                                  context.go('/register');
                                },
                          child: const Text(
                            'ليس لديك حساب؟ أنشئ حساباً',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _LoginHeader extends StatelessWidget {
  const _LoginHeader();

  @override
  Widget build(BuildContext context) {
    final iconSize = context.responsiveValue(
      mobile: 74,
      tablet: 84,
      desktop: 88,
    );

    return Column(
      children: [
        Container(
          width: iconSize,
          height: iconSize,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(26),
          ),
          child: Icon(
            Icons.document_scanner_outlined,
            color: AppColors.primary,
            size: context.responsiveValue(mobile: 36, tablet: 42, desktop: 44),
          ),
        ),
        const AppGap.xl(),
        Text(
          'Dental Scanner Booking',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: context.responsiveValue(
              mobile: 25,
              tablet: 29,
              desktop: 31,
            ),
            fontWeight: FontWeight.w900,
            height: 1.15,
          ),
        ),
        const AppGap.sm(),
        Text(
          'سجّل دخولك لإدارة وحجز مواعيد السكنر',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: context.responsiveValue(
              mobile: 14,
              tablet: 15,
              desktop: 16,
            ),
            fontWeight: FontWeight.w600,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
