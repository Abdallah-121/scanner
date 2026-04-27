import '../entities/app_user_entity.dart';
import '../repositories/auth_repository.dart';

class GetCurrentUserUseCase {
  const GetCurrentUserUseCase(this._repository);

  final AuthRepository _repository;

  Future<AppUserEntity?> call() {
    return _repository.getCurrentUser();
  }
}
