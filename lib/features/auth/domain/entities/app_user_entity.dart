import 'package:equatable/equatable.dart';

class AppUserEntity extends Equatable {
  const AppUserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  final String id;
  final String name;
  final String email;
  final UserRole role;

  bool get isAdmin => role == UserRole.admin;

  bool get isDoctor => role == UserRole.doctor;

  @override
  List<Object?> get props => [id, name, email, role];
}

enum UserRole { admin, doctor }
