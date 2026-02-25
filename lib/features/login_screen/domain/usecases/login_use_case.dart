import 'package:dartz/dartz.dart';
import 'package:e_commercy/core/failure.dart';
import 'package:e_commercy/features/login_screen/domain/entitiy/login_response_entity.dart';

import '../repo/login_repo.dart';

class LoginUseCase {
  final LoginRepo loginRepo;
  LoginUseCase(this.loginRepo);

  Future<Either<Failure, LoginResponseEntity>> call(String userName, String password) async {
    return await loginRepo.login(userName, password);
  }
}