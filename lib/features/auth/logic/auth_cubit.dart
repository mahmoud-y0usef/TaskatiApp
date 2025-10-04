import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskati/features/auth/logic/auth_state.dart';
import 'package:taskati/features/auth/data/model/auth_request.dart';
import 'package:taskati/features/profile/data/model/user_model.dart';
import 'package:taskati/features/auth/data/repo/auth_repo.dart';
import 'package:taskati/features/auth/data/repo/auth_repo_impl.dart'; // <-- Add this import

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;
  Timer? _sessionTimer;

  AuthCubit({AuthRepository? authRepository})
    : _authRepository = authRepository ?? AuthRepositoryImpl(),
      super(const AuthInitial());

  // Initialize authentication state
  Future<void> initialize() async {
    try {
      // First check if we have a stored token
      if (await _authRepository.isAuthenticated()) {
        // Validate the token by trying to get current user from server
        final user = await _authRepository.getCurrentUser();
        if (user != null) {
          // Token is valid, user is authenticated
          emit(AuthAuthenticated(user: user));
          _startSessionTimer();
        } else {
          // Token exists but is invalid, clear it and show login
          await _authRepository.logout();
          emit(const AuthUnauthenticated());
        }
      } else {
        // No token found, user needs to login
        emit(const AuthUnauthenticated());
      }
    } catch (e) {
      // Any error during initialization should clear auth and show login
      try {
        await _authRepository.logout();
      } catch (_) {}
      emit(const AuthUnauthenticated());
    }
  }

  // Login
  Future<void> login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    emit(const AuthLoginLoading());

    try {
      final request = LoginRequest(
        email: email.trim(),
        password: password,
        rememberMe: rememberMe,
      );

      final response = await _authRepository.login(request);

      if (response.success && response.user != null) {
        emit(AuthLoginSuccess(message: response.message, user: response.user!));
        emit(AuthAuthenticated(user: response.user!));
        _startSessionTimer();
      } else {
        emit(
          AuthLoginError(
            message: response.message,
            errorCode: response.error,
            fieldErrors: response.errors,
          ),
        );
      }
    } catch (e) {
      emit(
        AuthLoginError(
          message: 'Login failed: ${e.toString()}',
          errorCode: 'LOGIN_EXCEPTION',
        ),
      );
    }
  }

  // Register
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    String? phone,
  }) async {
    emit(const AuthRegisterLoading());

    try {
      final request = RegisterRequest(
        name: name.trim(),
        email: email.trim(),
        password: password,
        passwordConfirmation: passwordConfirmation,
        phone: phone?.trim(),
      );

      final response = await _authRepository.register(request);

      if (response.success && response.user != null) {
        emit(
          AuthRegisterSuccess(message: response.message, user: response.user!),
        );
        emit(AuthAuthenticated(user: response.user!));
        _startSessionTimer();
      } else {
        emit(
          AuthRegisterError(
            message: response.message,
            errorCode: response.error,
            fieldErrors: response.errors,
          ),
        );
      }
    } catch (e) {
      emit(
        AuthRegisterError(
          message: 'Registration failed: ${e.toString()}',
          errorCode: 'REGISTER_EXCEPTION',
        ),
      );
    }
  }

  // Forgot Password
  Future<void> forgotPassword({required String email}) async {
    print('🔄 AuthCubit: Starting forgot password for email: $email');
    emit(const AuthForgotPasswordLoading());

    try {
      final request = ForgotPasswordRequest(email: email.trim());
      print('📤 AuthCubit: Sending forgot password request');
      final response = await _authRepository.forgotPassword(request);
      print(
        '📥 AuthCubit: Forgot password response - Success: ${response.success}, Message: ${response.message}',
      );

      if (response.success) {
        print('✅ AuthCubit: Forgot password successful');
        emit(AuthForgotPasswordSuccess(message: response.message));
      } else {
        print('❌ AuthCubit: Forgot password failed - ${response.message}');
        emit(
          AuthForgotPasswordError(
            message: response.message,
            errorCode: response.error,
          ),
        );
      }
    } catch (e) {
      print('💥 AuthCubit: Forgot password exception - $e');
      emit(
        AuthForgotPasswordError(
          message: 'Forgot password failed: ${e.toString()}',
          errorCode: 'FORGOT_PASSWORD_EXCEPTION',
        ),
      );
    }
  }

  // Reset Password
  Future<void> resetPassword({
    required String email,
    required String token,
    required String password,
    required String passwordConfirmation,
  }) async {
    emit(const AuthLoading());

    try {
      final request = ResetPasswordRequest(
        email: email.trim(),
        token: token,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );

      final response = await _authRepository.resetPassword(request);

      if (response.success) {
        emit(AuthSuccess(message: response.message));
        // After successful password reset, user needs to login again
        emit(const AuthUnauthenticated());
      } else {
        emit(
          AuthError(
            message: response.message,
            errorCode: response.error,
            fieldErrors: response.errors,
          ),
        );
      }
    } catch (e) {
      emit(
        AuthError(
          message: 'Password reset failed: ${e.toString()}',
          errorCode: 'RESET_PASSWORD_EXCEPTION',
        ),
      );
    }
  }

  // Resend Verification
  Future<void> resendVerification({required String email}) async {
    emit(const AuthResendVerificationLoading());

    try {
      final request = ResendVerificationRequest(email: email.trim());
      final response = await _authRepository.resendVerification(request);

      if (response.success) {
        emit(AuthResendVerificationSuccess(message: response.message));
      } else {
        emit(
          AuthResendVerificationError(
            message: response.message,
            errorCode: response.error,
          ),
        );
      }
    } catch (e) {
      emit(
        AuthResendVerificationError(
          message: 'Resend verification failed: ${e.toString()}',
          errorCode: 'RESEND_VERIFICATION_EXCEPTION',
        ),
      );
    }
  }

  // Logout
  Future<void> logout() async {
    print('🔄 AuthCubit: Starting logout process');
    emit(const AuthLogoutLoading());

    try {
      print('📤 AuthCubit: Calling logout API');
      await _authRepository.logout();
      _cancelSessionTimer();

      print('✅ AuthCubit: Logout API successful, emitting logout success');
      // Emit logout success and let AuthWrapper handle navigation
      emit(const AuthLogoutSuccess());

      // Wait longer to ensure UI has time to show success message and navigate
      await Future.delayed(const Duration(milliseconds: 1500));

      print('🔄 AuthCubit: Transitioning to unauthenticated state');
      // Then transition to unauthenticated for future state consistency
      emit(const AuthUnauthenticated());
    } catch (e) {
      print('💥 AuthCubit: Logout failed - $e');
      emit(
        AuthLogoutError(
          message: 'Logout failed: ${e.toString()}',
          errorCode: 'LOGOUT_EXCEPTION',
        ),
      );
      // Even if logout fails, clear the session
      _cancelSessionTimer();

      // Small delay before transitioning to unauthenticated
      await Future.delayed(const Duration(milliseconds: 100));
      emit(const AuthUnauthenticated());
    }
  }

  // Get current user
  Future<UserModel?> getCurrentUser() async {
    try {
      return await _authRepository.getCurrentUser();
    } catch (e) {
      return null;
    }
  }

  // Check if user is authenticated
  Future<bool> isAuthenticated() async {
    try {
      return await _authRepository.isAuthenticated();
    } catch (e) {
      return false;
    }
  }

  // Check if email is verified
  Future<bool> isEmailVerified() async {
    try {
      return await _authRepository.isEmailVerified();
    } catch (e) {
      return false;
    }
  }

  // Clear error states
  void clearError() {
    if (state is AuthError) {
      emit(const AuthInitial());
    }
  }

  // Reset to initial state
  void reset() {
    emit(const AuthInitial());
  }

  // Session management
  void _startSessionTimer() {
    _cancelSessionTimer();
    // Auto logout after 24 hours of inactivity
    _sessionTimer = Timer(const Duration(hours: 24), () {
      logout();
    });
  }

  void _cancelSessionTimer() {
    _sessionTimer?.cancel();
    _sessionTimer = null;
  }

  // Extend session
  void extendSession() {
    if (state is AuthAuthenticated) {
      _startSessionTimer();
    }
  }

  // Clear all stored auth data (useful for debugging)
  Future<void> clearAllAuthData() async {
    try {
      _cancelSessionTimer();
      await _authRepository.logout();
      emit(const AuthUnauthenticated());
    } catch (e) {
      emit(const AuthUnauthenticated());
    }
  }

  // Update Profile
  Future<void> updateProfile({
    required String name,
    required String email,
    String? phone,
  }) async {
    print('🔄 AuthCubit: Starting profile update');
    emit(const AuthUpdateProfileLoading());

    try {
      final request = UpdateProfileRequest(
        name: name.trim(),
        email: email.trim(),
        phone: phone?.trim(),
      );

      print('📤 AuthCubit: Sending profile update request');
      final response = await _authRepository.updateProfile(request);
      print(
        '📥 AuthCubit: Profile update response - Success: ${response.success}, Message: ${response.message}',
      );

      if (response.success) {
        print('✅ AuthCubit: Profile updated successfully');
        if (response.user != null) {
          // Update the authenticated state with new user data
          emit(AuthAuthenticated(user: response.user!));
        }
        emit(
          AuthUpdateProfileSuccess(
            message: response.message,
            user: response.user,
          ),
        );
      } else {
        print('❌ AuthCubit: Profile update failed - ${response.message}');
        emit(
          AuthUpdateProfileError(
            message: response.message,
            errorCode: response.error,
            fieldErrors: response.errors,
          ),
        );
      }
    } catch (e) {
      print('💥 AuthCubit: Profile update exception - $e');
      emit(
        AuthUpdateProfileError(
          message: 'Profile update failed: ${e.toString()}',
          errorCode: 'UPDATE_PROFILE_EXCEPTION',
        ),
      );
    }
  }

  // Change Password
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String passwordConfirmation,
  }) async {
    print('🔄 AuthCubit: Starting password change');
    emit(const AuthChangePasswordLoading());

    try {
      final request = ChangePasswordRequest(
        currentPassword: currentPassword,
        newPassword: newPassword,
        passwordConfirmation: passwordConfirmation,
      );

      print('📤 AuthCubit: Sending password change request');
      final response = await _authRepository.changePassword(request);
      print(
        '📥 AuthCubit: Password change response - Success: ${response.success}, Message: ${response.message}',
      );

      if (response.success) {
        print('✅ AuthCubit: Password changed successfully');
        emit(AuthChangePasswordSuccess(message: response.message));
      } else {
        print('❌ AuthCubit: Password change failed - ${response.message}');
        emit(
          AuthChangePasswordError(
            message: response.message,
            errorCode: response.error,
          ),
        );
      }
    } catch (e) {
      print('💥 AuthCubit: Password change exception - $e');
      emit(
        AuthChangePasswordError(
          message: 'Password change failed: ${e.toString()}',
          errorCode: 'CHANGE_PASSWORD_EXCEPTION',
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _cancelSessionTimer();
    return super.close();
  }
}
