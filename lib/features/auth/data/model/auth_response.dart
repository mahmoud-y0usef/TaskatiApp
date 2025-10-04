import 'package:equatable/equatable.dart';
import 'package:taskati/features/profile/data/model/user_model.dart';

class AuthResponse extends Equatable {
  final bool success;
  final String message;
  final UserModel? user;
  final String? error;
  final Map<String, dynamic>? errors;

  const AuthResponse({
    required this.success,
    required this.message,
    this.user,
    this.error,
    this.errors,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    // Handle both 'success' (boolean) and 'status' (string) formats
    bool isSuccess = false;
    if (json['success'] is bool) {
      isSuccess = json['success'];
    } else if (json['status'] is String) {
      isSuccess = json['status'] == 'success';
    }

    // Extract user data and token
    UserModel? user;
    if (json['user'] != null) {
      // Your Laravel API format: user data is at root level 'user'
      final userData = Map<String, dynamic>.from(json['user']);

      // Add token from authorization object if it exists
      if (json['authorization'] != null &&
          json['authorization']['token'] != null) {
        userData['token'] = json['authorization']['token'];
      }

      user = UserModel.fromJson(userData);
    } else if (json['data'] != null) {
      // Fallback: token might be in data object
      user = UserModel.fromJson(json['data']);
    }

    return AuthResponse(
      success: isSuccess,
      message: json['message'] ?? '',
      user: user,
      error: json['error'],
      errors: json['errors'],
    );
  }

  factory AuthResponse.success({required String message, UserModel? user}) {
    return AuthResponse(success: true, message: message, user: user);
  }

  factory AuthResponse.error({
    required String message,
    String? error,
    Map<String, dynamic>? errors,
  }) {
    return AuthResponse(
      success: false,
      message: message,
      error: error,
      errors: errors,
    );
  }

  @override
  List<Object?> get props => [success, message, user, error, errors];
}

class LoginResponse extends AuthResponse {
  const LoginResponse({
    required super.success,
    required super.message,
    super.user,
    super.error,
    super.errors,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final authResponse = AuthResponse.fromJson(json);
    return LoginResponse(
      success: authResponse.success,
      message: authResponse.message,
      user: authResponse.user,
      error: authResponse.error,
      errors: authResponse.errors,
    );
  }
}

class RegisterResponse extends AuthResponse {
  const RegisterResponse({
    required super.success,
    required super.message,
    super.user,
    super.error,
    super.errors,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    final authResponse = AuthResponse.fromJson(json);
    return RegisterResponse(
      success: authResponse.success,
      message: authResponse.message,
      user: authResponse.user,
      error: authResponse.error,
      errors: authResponse.errors,
    );
  }
}

class ForgotPasswordResponse extends Equatable {
  final bool success;
  final String message;
  final String? error;

  const ForgotPasswordResponse({
    required this.success,
    required this.message,
    this.error,
  });

  factory ForgotPasswordResponse.fromJson(Map<String, dynamic> json) {
    // Handle both 'success' (boolean) and 'status' (string) formats
    bool isSuccess = false;
    if (json['success'] is bool) {
      isSuccess = json['success'];
    } else if (json['status'] is String) {
      isSuccess = json['status'] == 'success';
    }

    return ForgotPasswordResponse(
      success: isSuccess,
      message: json['message'] ?? '',
      error: json['error'],
    );
  }

  @override
  List<Object?> get props => [success, message, error];
}

class ResendVerificationResponse extends Equatable {
  final bool success;
  final String message;
  final String? error;

  const ResendVerificationResponse({
    required this.success,
    required this.message,
    this.error,
  });

  factory ResendVerificationResponse.fromJson(Map<String, dynamic> json) {
    // Handle both 'success' (boolean) and 'status' (string) formats
    bool isSuccess = false;
    if (json['success'] is bool) {
      isSuccess = json['success'];
    } else if (json['status'] is String) {
      isSuccess = json['status'] == 'success';
    }

    return ResendVerificationResponse(
      success: isSuccess,
      message: json['message'] ?? '',
      error: json['error'],
    );
  }

  @override
  List<Object?> get props => [success, message, error];
}

class UpdateProfileResponse extends Equatable {
  final bool success;
  final String message;
  final UserModel? user;
  final String? error;
  final Map<String, dynamic>? errors;

  const UpdateProfileResponse({
    required this.success,
    required this.message,
    this.user,
    this.error,
    this.errors,
  });

  factory UpdateProfileResponse.fromJson(Map<String, dynamic> json) {
    bool isSuccess = false;
    if (json['success'] is bool) {
      isSuccess = json['success'];
    } else if (json['status'] is String) {
      isSuccess = json['status'] == 'success';
    }

    UserModel? user;
    if (json['user'] != null) {
      user = UserModel.fromJson(json['user']);
    } else if (json['data'] != null && json['data']['user'] != null) {
      user = UserModel.fromJson(json['data']['user']);
    }

    return UpdateProfileResponse(
      success: isSuccess,
      message: json['message'] ?? '',
      user: user,
      error: json['error'],
      errors: json['errors'],
    );
  }

  @override
  List<Object?> get props => [success, message, user, error, errors];
}

class ChangePasswordResponse extends Equatable {
  final bool success;
  final String message;
  final String? error;

  const ChangePasswordResponse({
    required this.success,
    required this.message,
    this.error,
  });

  factory ChangePasswordResponse.fromJson(Map<String, dynamic> json) {
    bool isSuccess = false;
    if (json['success'] is bool) {
      isSuccess = json['success'];
    } else if (json['status'] is String) {
      isSuccess = json['status'] == 'success';
    }

    return ChangePasswordResponse(
      success: isSuccess,
      message: json['message'] ?? '',
      error: json['error'],
    );
  }

  @override
  List<Object?> get props => [success, message, error];
}
