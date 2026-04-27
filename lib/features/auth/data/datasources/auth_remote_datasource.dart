import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/app_user_entity.dart';
import '../models/app_user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AppUserModel?> getCurrentUser();

  Future<AppUserModel> login({required String email, required String password});

  Future<AppUserModel> register({
    required String name,
    required String email,
    required String password,
  });

  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
  }) : _firebaseAuth = firebaseAuth,
       _firestore = firestore;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  @override
  Future<AppUserModel?> getCurrentUser() async {
    final firebaseUser = _firebaseAuth.currentUser;

    if (firebaseUser == null) {
      return null;
    }

    return _getUserFromFirestore(firebaseUser.uid);
  }

  @override
  Future<AppUserModel> login({
    required String email,
    required String password,
  }) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final uid = credential.user?.uid;

    if (uid == null) {
      throw Exception('Login failed. User id is null.');
    }

    return _getUserFromFirestore(uid);
  }

  @override
  Future<AppUserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final firebaseUser = credential.user;

    if (firebaseUser == null) {
      throw Exception('Register failed. User is null.');
    }

    final user = AppUserModel(
      id: firebaseUser.uid,
      name: name.trim(),
      email: email.trim(),
      role: UserRole.doctor,
    );

    await _firestore.collection('users').doc(firebaseUser.uid).set({
      ...user.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    await firebaseUser.updateDisplayName(name.trim());

    return user;
  }

  @override
  Future<void> logout() {
    return _firebaseAuth.signOut();
  }

  Future<AppUserModel> _getUserFromFirestore(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();

    if (!doc.exists || doc.data() == null) {
      throw Exception('User profile was not found.');
    }

    return AppUserModel.fromMap(doc.data()!);
  }
}
