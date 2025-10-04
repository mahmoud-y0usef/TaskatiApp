import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/model/user_model.dart';
import '../data/repo/user_repo.dart';
import 'user_state.dart';
import 'dart:io';

class UserCubit extends Cubit<UserState> {
  final UserRepo userRepo;
  UserCubit(this.userRepo) : super(UserInitial());

  Future<void> getMe() async {
    emit(UserLoading());
    try {
      final user = await userRepo.getMe();
      emit(UserLoaded(user));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> updateProfile({required String name, required String email, String? phone}) async {
    emit(UserLoading());
    try {
      final user = await userRepo.updateProfile(name: name, email: email, phone: phone);
      emit(UserProfileUpdated(user));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> updatePassword({required String currentPassword, required String newPassword}) async {
    emit(UserLoading());
    try {
      await userRepo.updatePassword(currentPassword: currentPassword, newPassword: newPassword);
      emit(UserPasswordUpdated());
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> updateImage(File imageFile) async {
    emit(UserLoading());
    try {
      final user = await userRepo.updateImage(imageFile: imageFile);
      emit(UserImageUpdated(user));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
}

