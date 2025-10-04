import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'package:taskati/core/utils/cache_helper.dart';

import 'endpoints.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final Map<String, dynamic>? errors;

  ApiException({required this.message, this.statusCode, this.errors});

  @override
  String toString() => 'ApiException: $message';
}

class ApiService {
  static String get _baseUrl => ApiConfig.baseUrl;
  static Duration get _timeout => ApiConfig.requestTimeout;

  final http.Client _client = http.Client();

  // Singleton pattern
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  Future<Map<String, String>> _getHeaders({bool includeAuth = true}) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (includeAuth) {
      final token = await CacheHelper.getToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
        debugPrint('🔐 ApiService: Adding auth token to headers');
      } else {
        debugPrint('⚠️ ApiService: No auth token found');
      }
    } else {
      debugPrint('🚫 ApiService: Skipping auth token');
    }

    debugPrint('📋 ApiService: Headers prepared - $headers');
    return headers;
  }

  Future<Map<String, dynamic>> _handleResponse(http.Response response) async {
    final statusCode = response.statusCode;
    final responseBody = response.body;

    debugPrint('📥 ApiService: Response received');
    debugPrint('📊 Status Code: $statusCode');
    debugPrint('📄 Response Body: $responseBody');

    try {
      final decodedResponse = json.decode(responseBody) as Map<String, dynamic>;
      debugPrint('🔍 Decoded Response: $decodedResponse');

      if (statusCode >= 200 && statusCode < 300) {
        debugPrint('✅ ApiService: Request successful');
        return decodedResponse;
      } else {
        debugPrint('❌ ApiService: Request failed with status $statusCode');
        // Extract error message from different possible formats
        String errorMessage = 'Unknown error occurred';
        if (decodedResponse['message'] != null) {
          errorMessage = decodedResponse['message'];
        } else if (decodedResponse['error'] != null) {
          errorMessage = decodedResponse['error'];
        }

        throw ApiException(
          message: errorMessage,
          statusCode: statusCode,
          errors: decodedResponse['errors'],
        );
      }
    } catch (e) {
      debugPrint('💥 ApiService: Error parsing response: $e');
      if (e is ApiException) rethrow;

      // If JSON parsing fails, it might be a network issue or invalid response
      if (statusCode == 0) {
        throw ApiException(
          message: 'No internet connection or server unreachable',
          statusCode: statusCode,
        );
      } else {
        throw ApiException(
          message: 'Failed to parse response: $e',
          statusCode: statusCode,
        );
      }
    }
  }

  // Mock responses for testing
  Map<String, dynamic> _getMockResponse(String endpoint) {
    debugPrint('🎭 ApiService: Using mock response for endpoint: $endpoint');
    if (ApiConfig.enableMockMode) {
      if (endpoint.contains('login')) {
        return {
          'success': true,
          'message': 'Login successful',
          'data': {
            'id': '1',
            'name': 'Test User',
            'email': 'test@example.com',
            'token': 'mock_token_12345',
            'created_at': DateTime.now().toIso8601String(),
            'updated_at': DateTime.now().toIso8601String(),
          },
        };
      } else if (endpoint.contains('register')) {
        return {
          'success': true,
          'message': 'Registration successful',
          'data': {
            'id': '1',
            'name': 'Test User',
            'email': 'test@example.com',
            'token': 'mock_token_12345',
            'created_at': DateTime.now().toIso8601String(),
            'updated_at': DateTime.now().toIso8601String(),
          },
        };
      } else if (endpoint.contains('me') || endpoint.contains('user')) {
        // Mock user profile endpoint - returns user data if token exists
        return {
          'success': true,
          'message': 'User profile retrieved',
          'data': {
            'id': '1',
            'name': 'Test User',
            'email': 'test@example.com',
            'token': 'mock_token_12345',
            'is_email_verified': true,
            'created_at': DateTime.now().toIso8601String(),
            'updated_at': DateTime.now().toIso8601String(),
          },
        };
      } else if (endpoint.contains('logout')) {
        return {'success': true, 'message': 'Logged out successfully'};
      } else if (endpoint.contains('forgot-password')) {
        return {
          'success': true,
          'message': 'Password reset instructions sent to your email',
        };
      } else if (endpoint.contains('resend-verification')) {
        return {
          'success': true,
          'message': 'Verification email sent successfully',
        };
      }
    }
    debugPrint(
      '⚠️ ApiService: Mock mode enabled but endpoint not configured: $endpoint',
    );
    throw ApiException(message: 'Endpoint not configured for mock mode');
  }

  Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> data, {
    bool includeAuth = true,
  }) async {
    debugPrint('🚀 ApiService: Starting POST request');
    debugPrint('🎯 Endpoint: $endpoint');
    debugPrint('📤 Data: $data');
    debugPrint('🔒 Include Auth: $includeAuth');

    // Return mock response if enabled
    if (ApiConfig.enableMockMode) {
      debugPrint('🎭 ApiService: Mock mode enabled, returning mock response');
      await Future.delayed(
        const Duration(seconds: 1),
      ); // Simulate network delay
      return _getMockResponse(endpoint);
    }

    try {
      final uri = Uri.parse('$_baseUrl$endpoint');
      debugPrint('🌐 Full URL: $uri');

      final headers = await _getHeaders(includeAuth: includeAuth);
      final body = json.encode(data);
      debugPrint('📦 Request Body: $body');

      debugPrint('⏳ ApiService: Sending HTTP POST request...');
      final response = await _client
          .post(uri, headers: headers, body: body)
          .timeout(_timeout);

      return await _handleResponse(response);
    } on SocketException catch (e) {
      debugPrint(
        '🌐 ApiService: Socket Exception - No internet connection: $e',
      );
      throw ApiException(message: 'No internet connection');
    } on HttpException catch (e) {
      debugPrint('🚫 ApiService: HTTP Exception: $e');
      throw ApiException(message: 'HTTP error occurred');
    } on FormatException catch (e) {
      debugPrint('📄 ApiService: Format Exception: $e');
      throw ApiException(message: 'Invalid response format');
    } catch (e) {
      debugPrint('💥 ApiService: Unexpected error: $e');
      if (e is ApiException) rethrow;
      throw ApiException(message: 'Network error: $e');
    }
  }

  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? queryParams, //
    bool includeAuth = true,
  }) async {
    debugPrint('🚀 ApiService: Starting GET request');
    debugPrint('🎯 Endpoint: $endpoint');
    debugPrint('🔍 Query Params: $queryParams');
    debugPrint('🔒 Include Auth: $includeAuth');

    // Return mock response if enabled
    if (ApiConfig.enableMockMode) {
      debugPrint('🎭 ApiService: Mock mode enabled, returning mock response');
      await Future.delayed(
        const Duration(milliseconds: 500),
      ); // Simulate network delay
      return _getMockResponse(endpoint);
    }

    try {
      var uri = Uri.parse('$_baseUrl$endpoint');
      if (queryParams != null) {
        uri = uri.replace(queryParameters: queryParams);
      }
      debugPrint('🌐 Full URL: $uri');

      final headers = await _getHeaders(includeAuth: includeAuth);

      debugPrint('⏳ ApiService: Sending HTTP GET request...');
      final response = await _client
          .get(uri, headers: headers)
          .timeout(_timeout);

      return await _handleResponse(response);
    } on SocketException catch (e) {
      debugPrint(
        '🌐 ApiService: Socket Exception - No internet connection: $e',
      );
      throw ApiException(message: 'No internet connection');
    } on HttpException catch (e) {
      debugPrint('🚫 ApiService: HTTP Exception: $e');
      throw ApiException(message: 'HTTP error occurred');
    } on FormatException catch (e) {
      debugPrint('📄 ApiService: Format Exception: $e');
      throw ApiException(message: 'Invalid response format');
    } catch (e) {
      debugPrint('💥 ApiService: Unexpected error: $e');
      if (e is ApiException) rethrow;
      throw ApiException(message: 'Network error: $e');
    }
  }

  Future<Map<String, dynamic>> put(
    String endpoint,
    Map<String, dynamic> data, {
    bool includeAuth = true,
  }) async {
    debugPrint('🚀 ApiService: Starting PUT request');
    debugPrint('🎯 Endpoint: $endpoint');
    debugPrint('📤 Data: $data');
    debugPrint('🔒 Include Auth: $includeAuth');

    if (ApiConfig.enableMockMode) {
      debugPrint('🎭 ApiService: Mock mode enabled, returning mock response');
      await Future.delayed(const Duration(seconds: 1));
      return _getMockResponse(endpoint);
    }

    try {
      final uri = Uri.parse('$_baseUrl$endpoint');
      debugPrint('🌐 Full URL: $uri');

      final headers = await _getHeaders(includeAuth: includeAuth);
      final body = json.encode(data);
      debugPrint('📦 Request Body: $body');

      debugPrint('⏳ ApiService: Sending HTTP PUT request...');
      final response = await _client
          .put(uri, headers: headers, body: body)
          .timeout(_timeout);

      return await _handleResponse(response);
    } on SocketException catch (e) {
      debugPrint('🌐 ApiService: Socket Exception - No internet connection: $e');
      throw ApiException(message: 'No internet connection');
    } on HttpException catch (e) {
      debugPrint('🚫 ApiService: HTTP Exception: $e');
      throw ApiException(message: 'HTTP error occurred');
    } on FormatException catch (e) {
      debugPrint('📄 ApiService: Format Exception: $e');
      throw ApiException(message: 'Invalid response format');
    } catch (e) {
      debugPrint('💥 ApiService: Unexpected error: $e');
      if (e is ApiException) rethrow;
      throw ApiException(message: 'Network error: $e');
    }
  }

  Future<Map<String, dynamic>> delete(
    String endpoint, {
    bool includeAuth = true,
  }) async {
    debugPrint('🚀 ApiService: Starting DELETE request');
    debugPrint('🎯 Endpoint: $endpoint');
    debugPrint('🔒 Include Auth: $includeAuth');

    if (ApiConfig.enableMockMode) {
      debugPrint('🎭 ApiService: Mock mode enabled, returning mock response');
      await Future.delayed(const Duration(seconds: 1));
      return _getMockResponse(endpoint);
    }

    try {
      final uri = Uri.parse('$_baseUrl$endpoint');
      debugPrint('🌐 Full URL: $uri');

      final headers = await _getHeaders(includeAuth: includeAuth);

      debugPrint('⏳ ApiService: Sending HTTP DELETE request...');
      final response = await _client
          .delete(uri, headers: headers)
          .timeout(_timeout);

      return await _handleResponse(response);
    } on SocketException catch (e) {
      debugPrint('🌐 ApiService: Socket Exception - No internet connection: $e');
      throw ApiException(message: 'No internet connection');
    } on HttpException catch (e) {
      debugPrint('🚫 ApiService: HTTP Exception: $e');
      throw ApiException(message: 'HTTP error occurred');
    } on FormatException catch (e) {
      debugPrint('📄 ApiService: Format Exception: $e');
      throw ApiException(message: 'Invalid response format');
    } catch (e) {
      debugPrint('💥 ApiService: Unexpected error: $e');
      if (e is ApiException) rethrow;
      throw ApiException(message: 'Network error: $e');
    }
  }

  // Auth-specific methods
  Future<void> setAuthToken(String token) async {
    debugPrint('🔐 ApiService: Setting auth token');
    await CacheHelper.saveToken(token);
  }

  Future<void> clearAuthToken() async {
    debugPrint('🗑️ ApiService: Clearing auth token');
    await CacheHelper.removeToken();
  }

  Future<String?> getAuthToken() async {
    debugPrint('🔍 ApiService: Getting auth token');
    return await CacheHelper.getToken();
  }

  Future<bool> isAuthenticated() async {
    final token = await CacheHelper.getToken();
    final isAuth = token != null && token.isNotEmpty;
    debugPrint('🔐 ApiService: Is authenticated: $isAuth');
    return isAuth;
  }

  void dispose() {
    debugPrint('🔄 ApiService: Disposing HTTP client');
    _client.close();
  }
}
