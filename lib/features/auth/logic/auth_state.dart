import 'package:equatable/equatable.dart';
import 'package:taskati/features/profile/data/model/user_model.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

// Initial state
class AuthInitial extends AuthState {
  const AuthInitial();
}

// Loading states
class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthLoginLoading extends AuthLoading {
  const AuthLoginLoading();
}

class AuthRegisterLoading extends AuthLoading {
  const AuthRegisterLoading();
}

class AuthForgotPasswordLoading extends AuthLoading {
  const AuthForgotPasswordLoading();
}

class AuthResendVerificationLoading extends AuthLoading {
  const AuthResendVerificationLoading();
}

class AuthLogoutLoading extends AuthLoading {
  const AuthLogoutLoading();
}

class AuthUpdateProfileLoading extends AuthLoading {
  const AuthUpdateProfileLoading();
}

class AuthChangePasswordLoading extends AuthLoading {
  const AuthChangePasswordLoading();
}

// Success states
class AuthSuccess extends AuthState {
  final String message;
  final UserModel? user;

  const AuthSuccess({required this.message, this.user});

  @override
  List<Object?> get props => [message, user];
}

class AuthLoginSuccess extends AuthSuccess {
  const AuthLoginSuccess({required super.message, required super.user});
}

class AuthRegisterSuccess extends AuthSuccess {
  const AuthRegisterSuccess({required super.message, required super.user});
}

class AuthForgotPasswordSuccess extends AuthState {
  final String message;

  const AuthForgotPasswordSuccess({required this.message});

  @override
  List<Object> get props => [message];
}

class AuthResendVerificationSuccess extends AuthState {
  final String message;

  const AuthResendVerificationSuccess({required this.message});

  @override
  List<Object> get props => [message];
}

class AuthLogoutSuccess extends AuthState {
  const AuthLogoutSuccess();
}

class AuthUpdateProfileSuccess extends AuthState {
  final String message;
  final UserModel? user;

  const AuthUpdateProfileSuccess({required this.message, this.user});

  @override
  List<Object?> get props => [message, user];
}

class AuthChangePasswordSuccess extends AuthState {
  final String message;

  const AuthChangePasswordSuccess({required this.message});

  @override
  List<Object> get props => [message];
}

// Error states
class AuthError extends AuthState {
  final String message;
  final String? errorCode;
  final Map<String, dynamic>? fieldErrors;

  const AuthError({required this.message, this.errorCode, this.fieldErrors});

  @override
  List<Object?> get props => [message, errorCode, fieldErrors];
}

class AuthLoginError extends AuthError {
  const AuthLoginError({
    required super.message,
    super.errorCode,
    super.fieldErrors,
  });
}

class AuthRegisterError extends AuthError {
  const AuthRegisterError({
    required super.message,
    super.errorCode,
    super.fieldErrors,
  });
}

class AuthForgotPasswordError extends AuthError {
  const AuthForgotPasswordError({required super.message, super.errorCode});
}

class AuthResendVerificationError extends AuthError {
  const AuthResendVerificationError({required super.message, super.errorCode});
}

class AuthLogoutError extends AuthError {
  const AuthLogoutError({required super.message, super.errorCode});
}

class AuthUpdateProfileError extends AuthError {
  const AuthUpdateProfileError({
    required super.message,
    super.errorCode,
    super.fieldErrors,
  });
}

class AuthChangePasswordError extends AuthError {
  const AuthChangePasswordError({required super.message, super.errorCode});
}

// Authenticated state (when user is logged in)
class AuthAuthenticated extends AuthState {
  final UserModel user;

  const AuthAuthenticated({required this.user});

  @override
  List<Object> get props => [user];
}

// Unauthenticated state (when user is not logged in)
class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}
