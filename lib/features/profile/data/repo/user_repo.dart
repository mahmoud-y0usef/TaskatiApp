import '../model/user_model.dart';
import 'dart:io';

abstract class UserRepo {
  Future<UserModel> getMe();
  Future<UserModel> updateProfile({required String name, required String email, String? phone});
  Future<void> updatePassword({required String currentPassword, required String newPassword});
  Future<UserModel> updateImage({required File imageFile});
}

