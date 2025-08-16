import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Cubit
import 'package:flutter_application_1/features/auth/presentation/bloc/auth_cubit.dart';

// Usecases
import 'package:flutter_application_1/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:flutter_application_1/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:flutter_application_1/features/auth/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:flutter_application_1/features/auth/domain/usecases/sign_out_usecase.dart';

// Repository
import 'package:flutter_application_1/features/auth/data/repositories/auth_repository_impl.dart';

// Screens
import 'package:flutter_application_1/features/auth/presentation/pages/onboarding_main_screen.dart';
import 'package:flutter_application_1/features/auth/presentation/pages/signin_screen.dart';
import 'package:flutter_application_1/features/auth/presentation/pages/signup_screen.dart';
import 'package:flutter_application_1/features/auth/presentation/pages/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final bool seenOnboarding = prefs.getBool('seenOnboarding') ?? false;

  // Check Firebase login state
  final User? currentUser = FirebaseAuth.instance.currentUser;

  // Decide initial screen
  String initialRoute;
  if (!seenOnboarding) {
    initialRoute = '/onboarding';
  } else if (currentUser != null) {
    initialRoute = '/home';
  } else {
    initialRoute = '/signin';
  }

  runApp(MyApp(initialRoute: initialRoute));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    // create single instance of repository
    final authRepository = AuthRepositoryImpl(firebaseAuth: FirebaseAuth.instance);

    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (context) => AuthCubit(
            signUpUseCase: SignUpUseCase(authRepository),
            signInUseCase: SignInUseCase(authRepository),
            signInWithGoogleUseCase: SignInWithGoogleUseCase(authRepository),
            signOutUseCase: SignOutUseCase(authRepository),
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'SwiftShare',
        theme: ThemeData.dark(),
        initialRoute: initialRoute,
        routes: {
          '/onboarding': (context) => const OnboardingMainScreen(),
          '/signin': (context) => const SignInScreen(),
          '/signup': (context) => const SignUpScreen(),
          '/home': (context) => const HomeScreen(),
        },
      ),
    );
  }
}
