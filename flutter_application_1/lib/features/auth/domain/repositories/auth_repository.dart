import 'package:flutter_application_1/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> signInWithEmail(String email, String password);
  Future<UserEntity> signUpWithEmail(String name, String email, String password);
  Future<void> signOut();
  Stream<UserEntity?> getCurrentUser();
 Future<UserEntity> signInWithGoogle();
  Future<List<UserEntity>> getAllPublicProfiles();
  Future<Map<String, dynamic>> getPrivateInfo(String userId);
}
