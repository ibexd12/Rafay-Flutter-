import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter_application_1/features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories_impl/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/sign_in_usecase.dart';
import 'features/auth/domain/usecases/sign_up_usecase.dart';
import 'features/auth/domain/usecases/sign_out_usecase.dart';
import 'features/auth/domain/usecases/get_all_public_profiles_usecase.dart';
import 'features/auth/domain/usecases/get_private_info_usecase.dart';
import 'features/auth/presentation/bloc/auth_cubit.dart';
import 'features/auth/presentation/bloc/user_list_cubit.dart';
import 'features/auth/domain/usecases/sign_in_with_google_usecase.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Firebase Instances
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(
        firebaseAuth: sl(),
        firestore: sl(),
      ));

  // Repositories
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(
        remoteDataSource: sl(),
      ));

  // Use cases
  sl.registerLazySingleton(() => SignInUseCase(sl()));
  sl.registerLazySingleton(() => SignInWithGoogleUseCase(sl()));
  sl.registerLazySingleton(() => SignUpUseCase(sl()));
  sl.registerLazySingleton(() => SignOutUseCase(sl()));
  sl.registerLazySingleton(() => GetAllPublicProfilesUseCase(sl()));
  sl.registerLazySingleton(() => GetPrivateInfoUseCase(sl()));

  // Cubits
  sl.registerFactory(() => AuthCubit(
        signUpUseCase: sl(),
        signInUseCase: sl(),
        signInWithGoogleUseCase: sl(),
        signOutUseCase: sl(),
      ));

  sl.registerFactory(() => UserListCubit(
        getAllPublicProfiles: sl(),
        getPrivateInfo: sl(),
      ));
}
