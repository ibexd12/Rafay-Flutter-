import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_application_1/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:flutter_application_1/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:flutter_application_1/features/auth/domain/usecases/sign_out_usecase.dart';
import '../../domain/usecases/sign_in_with_google_usecase.dart';

class AuthCubit extends Cubit<UserEntity?> {
  final SignUpUseCase signUpUseCase;
  final SignInUseCase signInUseCase;
  final SignInWithGoogleUseCase signInWithGoogleUseCase;
  final SignOutUseCase signOutUseCase;

  AuthCubit({
    required this.signUpUseCase,
    required this.signInUseCase,
    required this.signInWithGoogleUseCase,
    required this.signOutUseCase,
  }) : super(null);

  /// Register a new user
  Future<void> register(String name, String email, String password) async {
    try {
      final user = await signUpUseCase(name, email, password);
      emit(user);
    } catch (e) {
      // Re-throw to let the UI handle the error
      rethrow;
    }
  }

  Future<void> loginWithGoogle() async {
    try {
      final user = await signInWithGoogleUseCase();
      emit(user);
    } catch (e) {
      // Re-throw to let the UI handle the error
      rethrow;
    }
  }

  /// Sign in existing user
  Future<void> login(String email, String password) async {
    try {
      final user = await signInUseCase(email, password);
      emit(user);
    } catch (e) {
      // Re-throw to let the UI handle the error
      rethrow;
    }
  }

  /// Sign out current user
  Future<void> logout() async {
    try {
      await signOutUseCase();
      emit(null);
    } catch (e) {
      // Re-throw to let the UI handle the error
      rethrow;
    }
  }
}
