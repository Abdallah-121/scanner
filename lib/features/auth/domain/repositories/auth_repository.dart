import '../entities/app_user_entity.dart';

abstract class AuthRepository {
  Future<AppUserEntity?> getCurrentUser();

  Future<AppUserEntity> login({
    required String email,
    required String password,
  });

  Future<AppUserEntity> register({
    required String name,
    required String email,
    required String password,
  });

  Future<void> logout();
}
