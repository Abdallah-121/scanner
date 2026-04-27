import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/features/auth/presentation/cubit/auth_state.dart';

import '../../domain/entities/app_user_entity.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required GetCurrentUserUseCase getCurrentUserUseCase,
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required LogoutUseCase logoutUseCase,
  }) : _getCurrentUserUseCase = getCurrentUserUseCase,
       _loginUseCase = loginUseCase,
       _registerUseCase = registerUseCase,
       _logoutUseCase = logoutUseCase,
       super(const AuthInitial());

  final GetCurrentUserUseCase _getCurrentUserUseCase;
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;

  Future<void> checkAuthStatus() async {
    emit(const AuthLoading());

    try {
      final user = await _getCurrentUserUseCase();

      if (user == null) {
        emit(const AuthUnauthenticated());
        return;
      }

      emit(AuthAuthenticated(user));
    } catch (error) {
      emit(AuthFailure(_mapAuthError(error)));
    }
  }

  Future<void> login({required String email, required String password}) async {
    emit(const AuthLoading());

    try {
      final user = await _loginUseCase(email: email, password: password);

      emit(AuthAuthenticated(user));
    } catch (error) {
      emit(AuthFailure(_mapAuthError(error)));
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());

    try {
      final user = await _registerUseCase(
        name: name,
        email: email,
        password: password,
      );

      emit(AuthAuthenticated(user));
    } catch (error) {
      emit(AuthFailure(_mapAuthError(error)));
    }
  }

  Future<void> logout() async {
    emit(const AuthLoading());

    try {
      await _logoutUseCase();
      emit(const AuthUnauthenticated());
    } catch (error) {
      emit(AuthFailure(_mapAuthError(error)));
    }
  }

  String _mapAuthError(Object error) {
    final message = error.toString();

    if (message.contains('user-not-found')) {
      return 'لا يوجد حساب بهذا البريد الإلكتروني';
    }

    if (message.contains('wrong-password')) {
      return 'كلمة المرور غير صحيحة';
    }

    if (message.contains('email-already-in-use')) {
      return 'هذا البريد مستخدم مسبقاً';
    }

    if (message.contains('weak-password')) {
      return 'كلمة المرور ضعيفة';
    }

    if (message.contains('invalid-email')) {
      return 'البريد الإلكتروني غير صالح';
    }

    if (message.contains('User profile was not found')) {
      return 'لم يتم العثور على بيانات المستخدم';
    }

    return 'حدث خطأ غير متوقع، حاول مرة أخرى';
  }
}
