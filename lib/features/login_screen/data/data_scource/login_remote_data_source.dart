import 'package:e_commercy/features/login_screen/data/models/login_response_model.dart';

import '../../../../core/networking/api_end_point.dart';
import '../../../../core/networking/dio_helper.dart';

abstract class LoginRemoteDataSource {
  Future<LoginResponseModel> login(String userName, String password);
}
class LoginRemoteDataSourceRepoImpl implements LoginRemoteDataSource {
  final DioHelper dioHelper; // ده الـ Instance member

  LoginRemoteDataSourceRepoImpl(this.dioHelper);

  @override
  Future<LoginResponseModel> login(String userName, String password) async {
    try {
      // ✅ التعديل هنا: استخدم dioHelper الصغير وليس DioHelper الكبير
      final responseData = await dioHelper.postRequest(
        endPoint: ApiEndPoint.login,
        data: {"username": userName, "password": password},
      );

      // بما إن الـ DioHelper دلوقتي بيرجع response.data مباشرة
      return LoginResponseModel.fromJson(responseData);
    } catch (e) {
      throw Exception("Error during login: $e");
    }
  }
}