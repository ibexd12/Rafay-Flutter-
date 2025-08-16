import 'package:flutter_application_1/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_application_1/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_application_1/features/auth/data/datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<UserEntity> signUpWithEmail(String name, String email, String password) {
    return remoteDataSource.signUpWithEmail(name, email, password);
  }

  @override
Future<List<UserEntity>> getAllPublicProfiles() {
  return remoteDataSource.getAllPublicProfiles();
}

  @override
Future<Map<String, dynamic>> getPrivateInfo(String userId) {
  return remoteDataSource.getPrivateInfo(userId);
}
  @override
  Future<UserEntity> signInWithEmail(String email, String password) {
    return remoteDataSource.signInWithEmail(email, password);
  }

  @override
  Future<void> signOut() {
    return remoteDataSource.signOut();
  }

  @override
  Stream<UserEntity?> getCurrentUser() {
    return remoteDataSource.getCurrentUser();
  }
   @override
  Future<UserEntity> signInWithGoogle() {
    return remoteDataSource.signInWithGoogle();
  }
}
