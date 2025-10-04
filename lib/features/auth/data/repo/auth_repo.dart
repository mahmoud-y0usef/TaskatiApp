import 'dart:async';
import 'package:taskati/features/auth/data/model/auth_request.dart';
import 'package:taskati/features/auth/data/model/auth_response.dart';
import 'package:taskati/features/profile/data/model/user_model.dart';

abstract class AuthRepository {
  Future<LoginResponse> login(LoginRequest request);
  Future<RegisterResponse> register(RegisterRequest request);
  Future<ForgotPasswordResponse> forgotPassword(ForgotPasswordRequest request);
  Future<AuthResponse> resetPassword(ResetPasswordRequest request);
  Future<ResendVerificationResponse> resendVerification(
    ResendVerificationRequest request,
  );
  Future<UpdateProfileResponse> updateProfile(UpdateProfileRequest request);
  Future<ChangePasswordResponse> changePassword(ChangePasswordRequest request);
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
  Future<bool> isAuthenticated();
  Future<bool> isEmailVerified();
}

