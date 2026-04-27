import '../../domain/entities/app_user_entity.dart';

class AppUserModel extends AppUserEntity {
  const AppUserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.role,
  });

  factory AppUserModel.fromMap(Map<String, dynamic> map) {
    return AppUserModel(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      role: _roleFromString(map['role'] as String?),
    );
  }

  factory AppUserModel.fromEntity(AppUserEntity entity) {
    return AppUserModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      role: entity.role,
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'email': email, 'role': role.name};
  }

  static UserRole _roleFromString(String? value) {
    switch (value) {
      case 'admin':
        return UserRole.admin;
      case 'doctor':
        return UserRole.doctor;
      default:
        throw Exception('Invalid user role: $value');
    }
  }
}
