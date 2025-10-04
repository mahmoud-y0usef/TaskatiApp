import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskati/features/auth/logic/auth_cubit.dart';
import 'package:taskati/features/auth/logic/auth_state.dart';
import 'package:taskati/features/auth/ui/sign_in_screen.dart';
import 'package:flutter/foundation.dart';

import '../../../home/ui/home_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        // Debug print to track state changes
        if (kDebugMode) {
          print('🔐 AuthWrapper: State changed to ${state.runtimeType}');
        }

        // Handle state changes that require immediate action
        if (state is AuthLogoutSuccess) {
          // Clear any sensitive data or cache when user logs out
          _clearSensitiveData();

          // Show success message
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('✅ Logged out successfully'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
          });
        }
      },
      builder: (context, state) {
        // Debug print for current state
        if (kDebugMode) {
          print('🏗️ AuthWrapper: Building UI for state ${state.runtimeType}');
        }

        // Show loading indicator while initializing or during loading states
        if (state is AuthInitial ||
            (state is AuthLoading &&
                state is! AuthLoginLoading &&
                state is! AuthRegisterLoading)) {
          if (kDebugMode) {
            print('⏳ AuthWrapper: Showing loading indicator');
          }
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Show main app if user is authenticated
        if (state is AuthAuthenticated) {
          if (kDebugMode) {
            print('✅ AuthWrapper: User authenticated, showing home screen');
          }
          return const HomeScreen();
        }

        // Redirect to home after successful login/register
        if (state is AuthLoginSuccess || state is AuthRegisterSuccess) {
          if (kDebugMode) {
            print(
              '🎉 AuthWrapper: Login/Register successful, showing home screen',
            );
          }
          // The state should transition to AuthAuthenticated automatically
          // But we show home screen just in case
          return const HomeScreen();
        }

        // Handle logout success - show sign in screen with success message
        if (state is AuthLogoutSuccess) {
          if (kDebugMode) {
            print('✅ AuthWrapper: Logout successful, showing sign in screen');
            print(
              '🏠 AuthWrapper: NAVIGATION HAPPENING NOW - Building SignInScreen',
            );
          }
          return const SignInScreen();
        }

        // Show sign in screen for all unauthenticated states
        // This includes: AuthUnauthenticated, AuthLoginError, AuthRegisterError,
        // AuthForgotPasswordError, and any other error states
        if (kDebugMode) {
          print(
            '🔑 AuthWrapper: User not authenticated (${state.runtimeType}), showing sign in screen',
          );
          print(
            '🏠 AuthWrapper: FINAL NAVIGATION - Building SignInScreen for unauthenticated state',
          );
        }
        return const SignInScreen();
      },
    );
  }

  void _clearSensitiveData() {
    // Add any cleanup logic here
    // For example: clear cached data, reset app state, etc.
    if (kDebugMode) {
      print('🧹 AuthWrapper: Clearing sensitive data');
    }
  }
}
