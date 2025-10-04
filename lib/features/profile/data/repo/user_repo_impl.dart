import 'dart:io';
import 'package:taskati/core/api/api_service.dart';
import 'package:taskati/core/api/endpoints.dart';
import '../model/user_model.dart';
import 'user_repo.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class UserRepoImpl implements UserRepo {
  final ApiService apiService = ApiService();

  @override
  Future<UserModel> getMe() async {
    final res = await apiService.get(ApiConfig.meEndpoint);
    return UserModel.fromJson(res['data']);
  }

  @override
  Future<UserModel> updateProfile({required String name, required String email, String? phone}) async {
    final res = await apiService.put(
      ApiConfig.updateProfileEndpoint,
      {
        'name': name,
        'email': email,
        if (phone != null) 'phone': phone,
      },
    );
    return UserModel.fromJson(res['data']);
  }

  @override
  Future<void> updatePassword({required String currentPassword, required String newPassword}) async {
    // Send as body, not query string
    await apiService.put(
      ApiConfig.updatePasswordEndpoint,
      {
        'current_password': currentPassword,
        'password': newPassword,
        'password_confirmation': newPassword,
      },
    );
  }

  @override
  Future<UserModel> updateImage({required File imageFile}) async {
    // رفع الصورة باستخدام Multipart POST على /api/image
    final uri = Uri.parse('${ApiConfig.baseUrl}${ApiConfig.updateImageEndpoint}');
    final token = await apiService.getAuthToken();

    final request = http.MultipartRequest('POST', uri)
      ..headers['Authorization'] = 'Bearer $token'
      ..files.add(await http.MultipartFile.fromPath('image', imageFile.path));

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    final statusCode = response.statusCode;
    final responseBody = response.body;

    if (statusCode >= 200 && statusCode < 300) {
      final decodedResponse = json.decode(responseBody) as Map<String, dynamic>;
      return UserModel.fromJson(decodedResponse['data']);
    } else {
      String errorMessage = 'Unknown error occurred';
      try {
        final decodedResponse = json.decode(responseBody) as Map<String, dynamic>;
        if (decodedResponse['message'] != null) {
          errorMessage = decodedResponse['message'];
        } else if (decodedResponse['error'] != null) {
          errorMessage = decodedResponse['error'];
        }
      } catch (_) {}
      throw Exception('Failed to upload image: $errorMessage');
    }
  }
}
