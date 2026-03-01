import 'package:dartz/dartz.dart';
import 'package:e_commercy/core/failure.dart';
import 'package:e_commercy/features/home_screen/domain/repo/home_repo.dart';

class GetCategoriesUseCase {
  final HomeRepo homeRepo;

  GetCategoriesUseCase(this.homeRepo);

  Future<Either<Failure, List<String>>> call() async =>
      await homeRepo.getCategories();
}
