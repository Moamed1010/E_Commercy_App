import 'package:dartz/dartz.dart';
import 'package:e_commercy/core/failure.dart';
import 'package:e_commercy/features/register_screen/domain/entity/user_entity.dart';
import 'package:e_commercy/features/register_screen/domain/repo/register_repo.dart';

class RegisterUseCase {
  final RegisterRepo registerRepo;
  RegisterUseCase(this.registerRepo);
  Future<Either<Failure, void>> call(UserEntity userEntity) async {
    return await registerRepo.register(userEntity);
  }
}
