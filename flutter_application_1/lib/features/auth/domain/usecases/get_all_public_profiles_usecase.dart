import 'package:flutter_application_1/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_application_1/features/auth/domain/repositories/auth_repository.dart';

class GetAllPublicProfilesUseCase {
  final AuthRepository repository;
  GetAllPublicProfilesUseCase(this.repository);

  Future<List<UserEntity>> call() {
    return repository.getAllPublicProfiles();
  }
}
