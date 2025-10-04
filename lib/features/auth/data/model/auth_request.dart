import 'package:equatable/equatable.dart';

class LoginRequest extends Equatable {
  final String email;
  final String password;
  final bool rememberMe;

  const LoginRequest({
    required this.email,
    required this.password,
    this.rememberMe = false,
  });

  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password, 'remember_me': rememberMe};
  }

  @override
  List<Object?> get props => [email, password, rememberMe];
}

class RegisterRequest extends Equatable {
  final String name;
  final String email;
  final String password;
  final String passwordConfirmation;
  final String? phone;

  const RegisterRequest({
    required this.name,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
    this.phone,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
      if (phone != null) 'phone': phone,
    };
  }

  @override
  List<Object?> get props => [
    name,
    email,
    password,
    passwordConfirmation,
    phone,
  ];
}

class ForgotPasswordRequest extends Equatable {
  final String email;

  const ForgotPasswordRequest({required this.email});

  Map<String, dynamic> toJson() {
    return {'email': email};
  }

  @override
  List<Object?> get props => [email];
}

class ResetPasswordRequest extends Equatable {
  final String email;
  final String token;
  final String password;
  final String passwordConfirmation;

  const ResetPasswordRequest({
    required this.email,
    required this.token,
    required this.password,
    required this.passwordConfirmation,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'token': token,
      'password': password,
      'password_confirmation': passwordConfirmation,
    };
  }

  @override
  List<Object?> get props => [email, token, password, passwordConfirmation];
}

class ResendVerificationRequest extends Equatable {
  final String email;

  const ResendVerificationRequest({required this.email});

  Map<String, dynamic> toJson() {
    return {'email': email};
  }

  @override
  List<Object?> get props => [email];
}

class UpdateProfileRequest extends Equatable {
  final String name;
  final String email;
  final String? phone;

  const UpdateProfileRequest({
    required this.name,
    required this.email,
    this.phone,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      if (phone != null && phone!.isNotEmpty) 'phone': phone,
    };
  }

  @override
  List<Object?> get props => [name, email, phone];
}

class ChangePasswordRequest extends Equatable {
  final String currentPassword;
  final String newPassword;
  final String passwordConfirmation;

  const ChangePasswordRequest({
    required this.currentPassword,
    required this.newPassword,
    required this.passwordConfirmation,
  });

  Map<String, dynamic> toJson() {
    return {
      'current_password': currentPassword,
      'password': newPassword,
      'password_confirmation': passwordConfirmation,
    };
  }

  @override
  List<Object?> get props => [
    currentPassword,
    newPassword,
    passwordConfirmation,
  ];
}
