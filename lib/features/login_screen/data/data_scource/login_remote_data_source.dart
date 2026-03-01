import 'package:e_commercy/core/dependencyinjection/service_locator.dart';
import 'package:e_commercy/core/storage_helper/storage_helper.dart';
import 'package:e_commercy/features/login_screen/data/models/login_response_model.dart';

import '../../../../core/networking/api_end_point.dart';
import '../../../../core/networking/dio_helper.dart';

abstract class LoginRemoteDataSource {
  Future<LoginResponseModel> login(String userName, String password);
}

class LoginRemoteDataSourceRepoImpl implements LoginRemoteDataSource {
  final DioHelper dioHelper;
  final StorageHelper storageHelper;

  LoginRemoteDataSourceRepoImpl(this.dioHelper, this.storageHelper);

  @override
  Future<LoginResponseModel> login(String userName, String password) async {
    try {
      final responseData = await dioHelper.postRequest(
        endPoint: ApiEndPoint.login,
        data: {"username": userName, "password": password},
      );
      final loginModel = LoginResponseModel.fromJson(responseData);

      if (loginModel.token != null) {
        await sl<StorageHelper>().saveToken(responseData["token"]);
      }
      return loginModel;
    } catch (e) {
      throw Exception("Error during login: $e");
    }
  }
}
