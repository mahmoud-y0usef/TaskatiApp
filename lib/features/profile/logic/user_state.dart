import '../data/model/user_model.dart';

abstract class UserState {}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UserLoaded extends UserState {
  final UserModel user;
  UserLoaded(this.user);
}

class UserError extends UserState {
  final String message;
  UserError(this.message);
}

class UserImageUpdated extends UserState {
  final UserModel user;
  UserImageUpdated(this.user);
}

class UserProfileUpdated extends UserState {
  final UserModel user;
  UserProfileUpdated(this.user);
}

class UserPasswordUpdated extends UserState {}

