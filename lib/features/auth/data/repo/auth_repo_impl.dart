import 'dart:async';
import 'dart:convert';
import 'package:taskati/features/auth/data/model/auth_request.dart';
import 'package:taskati/features/auth/data/model/auth_response.dart';
import 'package:taskati/features/profile/data/model/user_model.dart';
import 'package:taskati/core/api/api_service.dart';
import 'package:taskati/core/api/endpoints.dart';
import 'package:taskati/core/utils/cache_helper.dart';
import 'auth_repo.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiService _apiService;

  AuthRepositoryImpl({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    final response = await _apiService.post(
      ApiConfig.loginEndpoint,
      request.toJson(),
    );
    // Store token and user data if login is successful
    // Laravel API: token is in response['authorization']['token']
    if (response['authorization'] != null && response['authorization']['token'] != null) {
      final token = response['authorization']['token'];
      await _apiService.setAuthToken(token);
      await CacheHelper.saveToken(token);
    }
    // Save user if exists
    if (response['user'] != null) {
      await CacheHelper.saveUser(UserModel.fromJson({
        ...response['user'],
        if (response['authorization'] != null && response['authorization']['token'] != null)
          'token': response['authorization']['token'],
      }));
    }
    return LoginResponse.fromJson(response);
  }

  @override
  Future<RegisterResponse> register(RegisterRequest request) async {
    final response = await _apiService.post(
      ApiConfig.registerEndpoint,
      request.toJson(),
    );
    // Store token and user data if registration is successful
    if (response['authorization'] != null && response['authorization']['token'] != null) {
      final token = response['authorization']['token'];
      await _apiService.setAuthToken(token);
      await CacheHelper.saveToken(token);
    }
    if (response['user'] != null) {
      await CacheHelper.saveUser(UserModel.fromJson({
        ...response['user'],
        if (response['authorization'] != null && response['authorization']['token'] != null)
          'token': response['authorization']['token'],
      }));
    }
    return RegisterResponse.fromJson(response);
  }

  @override
  Future<ForgotPasswordResponse> forgotPassword(
    ForgotPasswordRequest request,
  ) async {
    final response = await _apiService.post(
      ApiConfig.forgotPasswordEndpoint,
      request.toJson(),
    );
    return ForgotPasswordResponse.fromJson(response);
  }

  @override
  Future<AuthResponse> resetPassword(ResetPasswordRequest request) async {
    final response = await _apiService.post(
      ApiConfig.resetPasswordEndpoint,
      request.toJson(),
    );
    return AuthResponse.fromJson(response);
  }

  @override
  Future<ResendVerificationResponse> resendVerification(
    ResendVerificationRequest request,
  ) async {
    final response = await _apiService.post(
      ApiConfig.resendVerificationEndpoint,
      request.toJson(),
    );
    return ResendVerificationResponse.fromJson(response);
  }

  @override
  Future<void> logout() async {
    await _apiService.clearAuthToken();
    await CacheHelper.removeToken();
    await CacheHelper.removeUser();
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    return await CacheHelper.getUser();
  }

  @override
  Future<bool> isAuthenticated() async {
    return await _apiService.isAuthenticated();
  }

  @override
  Future<bool> isEmailVerified() async {
    final user = await getCurrentUser();
    return user?.isEmailVerified ?? false;
  }

  @override
  Future<UpdateProfileResponse> updateProfile(
    UpdateProfileRequest request,
  ) async {
    // Use POST since ApiService does not have a put method
    final response = await _apiService.put(
      ApiConfig.updateProfileEndpoint,
      request.toJson(),
    );
    if (response['data'] != null) {
      final user = UserModel.fromJson(response['data']);
      await CacheHelper.saveUser(user);
    }
    return UpdateProfileResponse.fromJson(response);
  }

  @override
  Future<ChangePasswordResponse> changePassword(
    ChangePasswordRequest request,
  ) async {
    final response = await _apiService.put(
      ApiConfig.changePasswordEndpoint,
      request.toJson(),
    );
    return ChangePasswordResponse.fromJson(response);
  }
}
