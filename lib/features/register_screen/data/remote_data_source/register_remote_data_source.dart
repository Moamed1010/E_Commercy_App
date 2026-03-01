import 'package:e_commercy/core/networking/api_end_point.dart';
import 'package:e_commercy/core/networking/dio_helper.dart';
import 'package:e_commercy/features/register_screen/data/model/user_model.dart';

abstract class RegisterRemoteDataSource {
  Future<void> register(UserModel userModel);
}

class RegisterRemoteDataSourceImp implements RegisterRemoteDataSource {
  final DioHelper dioHelper;

  RegisterRemoteDataSourceImp(this.dioHelper);

  @override
  Future<void> register(UserModel userModel) {
    return dioHelper.postRequest(
      endPoint: ApiEndPoint.register,
      data: userModel.toJson(),
    );
  }
}
