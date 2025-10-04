class ApiConfig {
  // TODO: Replace with your actual API base URL
  // Use 10.0.2.2 for Android emulator to access host machine
  // Use 127.0.0.1 for iOS simulator or real device on same network
  static const String baseUrl = 'https://taskati-api-z32pf.sevalla.app/api';

  // API Endpoints
   /// Authentication Endpoints
  static const String loginEndpoint = '/login';
  static const String registerEndpoint = '/register';
  static const String forgotPasswordEndpoint = '/forgot-password';
  static const String resetPasswordEndpoint = '/auth/reset-password';
  static const String resendVerificationEndpoint = '/forgot-password';
  static const String logoutEndpoint = '/logout';

  /// User Profile Endpoints
  static const String meEndpoint = '/me';
  static const String updateImageEndpoint = '/image';
  static const String updatePasswordEndpoint = '/password';
  static const String updateProfileEndpoint = '/profile';
  static const String changePasswordEndpoint = '/password';

  /// Task Management Endpoints
  static const String tasksEndpoint = '/tasks';


  // Request timeouts
  static const Duration requestTimeout = Duration(seconds: 30);
  static const Duration connectionTimeout = Duration(seconds: 30);

  // For testing purposes, you can enable mock mode
  static const bool enableMockMode = false; // Set to false for production
}
