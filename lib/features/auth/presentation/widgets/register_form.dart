import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';
import 'package:seraj/features/auth/presentation/cubit/auth_state.dart';
import 'package:seraj/features/doctor/presentation/pages/doctor_home_page.dart';

import '../../../../core/feedback/app_snackbar.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_gap.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../cubit/auth_cubit.dart';
import '../pages/login_page.dart';
import 'register_header.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onRegisterPressed() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    context.read<AuthCubit>().register(
      name: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (previous, current) {
        return current is AuthFailure || current is AuthAuthenticated;
      },
      listener: (context, state) {
        if (state is AuthFailure) {
          AppSnackbar.showError(context, message: state.message);
        }

        if (state is AuthAuthenticated) {
          AppSnackbar.showSuccess(context, message: 'تم إنشاء الحساب بنجاح');

          context.go(DoctorHomePage.routePath);
        }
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
                  context.responsiveValue(mobile: 24, tablet: 32, desktop: 36),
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
                      const RegisterHeader(),
                      const AppGap.xxl(),
                      AppTextField(
                        controller: _nameController,
                        labelText: 'الاسم الكامل',
                        hintText: 'Dr. Ahmad',
                        prefixIcon: Icons.person_outline,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          final name = value?.trim() ?? '';

                          if (name.isEmpty) {
                            return 'أدخل الاسم الكامل';
                          }

                          if (name.length < 3) {
                            return 'الاسم قصير جداً';
                          }

                          return null;
                        },
                      ),
                      const AppGap.lg(),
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
                        onSubmitted: (_) => _onRegisterPressed(),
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
                        text: 'إنشاء حساب',
                        icon: Icons.person_add_alt_1_rounded,
                        isLoading: isLoading,
                        onPressed: isLoading ? null : _onRegisterPressed,
                      ),
                      const AppGap.lg(),
                      TextButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                context.go(LoginPage.routePath);
                              },
                        child: const Text(
                          'لديك حساب؟ سجّل الدخول',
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
    );
  }
}
