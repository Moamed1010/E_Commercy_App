import 'package:dartz/dartz.dart';
import 'package:e_commercy/core/failure.dart';
import 'package:e_commercy/features/home_screen/domain/entity/product_entity.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<String>>> getCategories();
  Future<Either<Failure, List<ProductEntity>>> getAllProducts();
  Future<Either<Failure, List<ProductEntity>>> getProductsByCategory(String categoryName);
}
