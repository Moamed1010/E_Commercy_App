import 'package:dartz/dartz.dart';
import 'package:e_commercy/core/failure.dart';
import 'package:e_commercy/features/register_screen/domain/entity/user_entity.dart';

abstract class RegisterRepo {
  Future<Either<Failure, void>> register(UserEntity userEntity);
}
