import 'package:e_commercy/features/register_screen/domain/entity/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.username,
    required super.email,
    required super.password,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    username: json['username'],
    email: json['email'],
    password: json['password'],
  );

  Map<String, dynamic> toJson() => {
    'username': username,
    'email': email,
    'password': password,

  };
}
