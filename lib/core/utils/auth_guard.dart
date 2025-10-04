import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskati/features/auth/logic/auth_cubit.dart';
import 'package:taskati/features/auth/logic/auth_state.dart';
import 'package:taskati/features/profile/data/model/user_model.dart';
import 'package:taskati/features/auth/ui/sign_in_screen.dart';

class AuthGuard {
  /// Checks if user is authenticated
  static bool isAuthenticated(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    return authState is AuthAuthenticated;
  }

  /// Redirects to login if not authenticated
  /// Returns true if user is authenticated, false if redirected to login
  static bool requireAuth(BuildContext context, {String? message}) {
    if (!isAuthenticated(context)) {
      redirectToLogin(context, message: message);
      return false;
    }
    return true;
  }

  /// Redirects to login screen and clears navigation stack
  static void redirectToLogin(BuildContext context, {String? message}) {
    // Show message if provided
    if (message != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }

    // Logout user to clear any invalid tokens
    context.read<AuthCubit>().logout();

    // Navigate to login and clear all previous routes
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const SignInScreen()),
      (route) => false,
    );
  }

  /// Handles session expiry or unauthorized access
  static void handleSessionExpired(BuildContext context) {
    redirectToLogin(
      context,
      message: 'Your session has expired. Please login again.',
    );
  }

  /// Handles unauthorized access
  static void handleUnauthorized(BuildContext context) {
    redirectToLogin(
      context,
      message: 'You are not authorized to access this feature.',
    );
  }

  /// Creates an authentication wrapper for widgets that require authentication
  static Widget requireAuthWrapper({
    required BuildContext context,
    required Widget child,
    Widget? fallback,
    String? unauthorizedMessage,
  }) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state is AuthAuthenticated) {
          return child;
        }

        // Show fallback widget or redirect to login
        if (fallback != null) {
          return fallback;
        }

        // Automatically redirect to login
        WidgetsBinding.instance.addPostFrameCallback((_) {
          redirectToLogin(
            context,
            message: unauthorizedMessage ?? 'Please login to continue',
          );
        });

        // Return empty container while redirecting
        return const SizedBox.shrink();
      },
    );
  }
}

/// Extension methods for easier access to auth functionality
extension AuthContextExtension on BuildContext {
  /// Check if user is authenticated
  bool get isAuthenticated => AuthGuard.isAuthenticated(this);

  /// Require authentication with automatic redirect
  bool requireAuth({String? message}) =>
      AuthGuard.requireAuth(this, message: message);

  /// Redirect to login
  void redirectToLogin({String? message}) =>
      AuthGuard.redirectToLogin(this, message: message);

  /// Handle session expired
  void handleSessionExpired() => AuthGuard.handleSessionExpired(this);

  /// Handle unauthorized access
  void handleUnauthorized() => AuthGuard.handleUnauthorized(this);

  /// Get current user from auth state
  UserModel? get currentUser {
    final authState = read<AuthCubit>().state;
    if (authState is AuthAuthenticated) {
      return authState.user;
    }
    return null;
  }
}

/// Widget mixin for screens that require authentication
mixin AuthRequiredMixin<T extends StatefulWidget> on State<T> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.requireAuth()) {
        // User was redirected to login
        return;
      }
    });
  }
}

/// Authentication-aware route
class AuthRoute<T> extends MaterialPageRoute<T> {
  AuthRoute({
    required WidgetBuilder builder,
    super.settings,
    bool requireAuth = true,
    String? unauthorizedMessage,
  }) : super(
         builder: (context) {
           if (!requireAuth) {
             return builder(context);
           }

           return AuthGuard.requireAuthWrapper(
             context: context,
             child: builder(context),
             unauthorizedMessage: unauthorizedMessage,
           );
         },
       );
}
