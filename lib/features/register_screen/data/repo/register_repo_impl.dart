import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:e_commercy/core/failure.dart';
import 'package:e_commercy/features/register_screen/data/model/user_model.dart';
import 'package:e_commercy/features/register_screen/data/remote_data_source/register_remote_data_source.dart';
import 'package:e_commercy/features/register_screen/domain/entity/user_entity.dart';
import 'package:e_commercy/features/register_screen/domain/repo/register_repo.dart';

class RegisterRepoImpl implements RegisterRepo {
  final RegisterRemoteDataSource registerRemoteDataSource;

  RegisterRepoImpl(this.registerRemoteDataSource);

  @override

  Future<Either<Failure, void>> register(UserEntity userEntity) async {
    try {

      final userModel = UserModel(
        username: userEntity.username,
        email: userEntity.email,
        password: userEntity.password,
      );

      await registerRemoteDataSource.register(userModel);

      return const Right(null);
      
    } catch (e) {
      if (e is DioException) {
      
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }
}