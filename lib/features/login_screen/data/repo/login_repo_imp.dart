import 'package:dartz/dartz.dart';
import 'package:e_commercy/core/failure.dart';
import 'package:e_commercy/features/login_screen/data/data_scource/login_remote_data_source.dart';
import 'package:e_commercy/features/login_screen/domain/entitiy/login_response_entity.dart';

import '../../domain/repo/login_repo.dart';

class LoginRepoImp implements LoginRepo {
  final LoginRemoteDataSource remoteDataSource;
  LoginRepoImp(this.remoteDataSource);

  @override
  Future<Either<Failure, LoginResponseEntity>> login(String userName, String password) async {
    try {
      final loginResponseModel = await remoteDataSource.login(userName, password);
      return Right(loginResponseModel); 
    } catch (e) {
      return Left(ServerFailure(e.toString())); 
    }
  }
}
