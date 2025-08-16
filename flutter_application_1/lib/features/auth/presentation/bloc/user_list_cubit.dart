import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_application_1/features/auth/domain/usecases/get_all_public_profiles_usecase.dart';
import 'package:flutter_application_1/features/auth/domain/usecases/get_private_info_usecase.dart';

class UserListState {
  final List<UserEntity> users;
  final bool isAdmin;
  UserListState({required this.users, required this.isAdmin});
}

class UserListCubit extends Cubit<UserListState> {
  final GetAllPublicProfilesUseCase getAllPublicProfiles;
  final GetPrivateInfoUseCase getPrivateInfo;

  UserListCubit({
    required this.getAllPublicProfiles,
    required this.getPrivateInfo,
  }) : super(UserListState(users: [], isAdmin: false));

  Future<void> loadUsers(bool isAdmin) async {
    final users = await getAllPublicProfiles();
    List<UserEntity> updatedUsers = users;
    
    if (isAdmin) {
      updatedUsers = [];
      for (var user in users) {
        final privateInfo = await getPrivateInfo(user.uid);
        final updatedUser = user.copyWith(
          deviceName: privateInfo['deviceName'],
          ip: privateInfo['ip'],
        );
        updatedUsers.add(updatedUser);
      }
    }
    emit(UserListState(users: updatedUsers, isAdmin: isAdmin));
  }
}
