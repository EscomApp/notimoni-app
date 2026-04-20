import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notimoni/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:notimoni/features/auth/presentation/screens/login_screen.dart';
import 'package:notimoni/features/transactions/presentation/screens/root_screen.dart';

class AuthGateScreen extends StatelessWidget {
  const AuthGateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state.status == AuthStatus.authenticated) {
          return const RootScreen();
        }
        if (state.status == AuthStatus.restoring) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return const LoginScreen();
      },
    );
  }
}

