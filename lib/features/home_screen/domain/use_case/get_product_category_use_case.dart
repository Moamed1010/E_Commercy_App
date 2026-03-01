import 'package:dartz/dartz.dart';
import 'package:e_commercy/core/failure.dart';
import 'package:e_commercy/features/home_screen/domain/entity/product_entity.dart';
import 'package:e_commercy/features/home_screen/domain/repo/home_repo.dart';

class GetProductCategoryUseCase {
  final HomeRepo homeRepo;

  GetProductCategoryUseCase(this.homeRepo);

  Future<Either<Failure, List<ProductEntity>>> call(String categoryName) =>
      homeRepo.getProductsByCategory(categoryName);
}
