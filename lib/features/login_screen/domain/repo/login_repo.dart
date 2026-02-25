import '../../../../core/failure.dart';
import '../entitiy/login_response_entity.dart';

import 'package:dartz/dartz.dart';

abstract class LoginRepo {
  Future<Either<Failure, LoginResponseEntity>> login(String userName, String password);
}