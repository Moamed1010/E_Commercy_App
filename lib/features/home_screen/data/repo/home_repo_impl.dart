import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:e_commercy/core/failure.dart';
import 'package:e_commercy/features/home_screen/data/data_source/home_remot_data_source.dart';
import 'package:e_commercy/features/home_screen/domain/entity/product_entity.dart';
import 'package:e_commercy/features/home_screen/domain/repo/home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  final HomeRemoteDataSource homeRemotDataSource;

  HomeRepoImpl(this.homeRemotDataSource);
  @override
  Future<Either<Failure, List<String>>> getCategories() async {
    try {
      final result = await homeRemotDataSource.getCategories();
      return Right(result);
    } catch (e) {
      if (e is DioException) return Left(ServerFailure.fromDioError(e));
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getAllProducts() async {
    try {
      final result = await homeRemotDataSource.getAllProducts();
      return Right(result);
    } catch (e) {
      if (e is DioException) return Left(ServerFailure.fromDioError(e));
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getProductsByCategory(
    String categoryName,
  ) async {
    try {
      final result = await homeRemotDataSource.getProductsByCategory(
        categoryName,
      );
      return Right(result);
    } catch (e) {
      if (e is DioException) return Left(ServerFailure.fromDioError(e));
      return Left(ServerFailure(e.toString()));
    }
  }
}
