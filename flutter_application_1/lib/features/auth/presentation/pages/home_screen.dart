import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              try {
                await authCubit.logout();
                if (!context.mounted) return;
                Navigator.of(context).pushReplacementNamed('/signin');
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Logout failed: $e')),
                );
              }
            },
          ),
        ],
      ),
      body: Center(
        child: BlocBuilder<AuthCubit, dynamic>(
          builder: (context, user) {
            if (user == null) {
              return const Text('No user logged in.');
            }

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Welcome, ${user.name ?? user.email}',
                  style: const TextStyle(fontSize: 24),
                ),
                const SizedBox(height: 16),
                Text('Email: ${user.email}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () async {
                    try {
                      await authCubit.logout();
                      if (!context.mounted) return;
                      Navigator.of(context).pushReplacementNamed('/signin');
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Logout failed: $e')),
                      );
                    }
                  },
                  child: const Text('Logout'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
