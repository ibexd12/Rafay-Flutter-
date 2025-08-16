import 'package:flutter_application_1/features/auth/domain/repositories/auth_repository.dart';

class GetPrivateInfoUseCase {
  final AuthRepository repository;
  GetPrivateInfoUseCase(this.repository);

  Future<Map<String, dynamic>> call(String userId) {
    return repository.getPrivateInfo(userId);
  }
}
