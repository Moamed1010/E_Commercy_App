import '../../domain/entitiy/login_response_entity.dart';

class LoginResponseModel extends LoginResponseEntity { // وراثة من الـ Entity
  LoginResponseModel({super.token});

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      token: json['token'],
    );
  }
 Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['token'] = token;
    return data;
 }  
}