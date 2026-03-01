import 'package:e_commercy/core/networking/api_end_point.dart';
import 'package:e_commercy/core/networking/dio_helper.dart';
import 'package:e_commercy/features/home_screen/data/model/product_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<String>> getCategories();
  Future<List<ProductModel>> getAllProducts();
  Future<List<ProductModel>> getProductsByCategory(String categoryName);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final DioHelper dioHelper;

  HomeRemoteDataSourceImpl(this.dioHelper);

  @override
  Future<List<String>> getCategories() async {
    final response = await dioHelper.getRequest(
      endPoint: ApiEndPoint.categories,
    );
    return List<String>.from(response);
  }

  @override
  Future<List<ProductModel>> getAllProducts() async {
    final response = await dioHelper.getRequest(endPoint: ApiEndPoint.products);
    return (response as List).map((e) => ProductModel.fromJson(e)).toList();
  }

  @override
  Future<List<ProductModel>> getProductsByCategory(String categoryName) async {
    final response = await dioHelper.getRequest(

      endPoint: "${ApiEndPoint.categoryProducts}$categoryName",
    );
    
    return (response as List).map((e) => ProductModel.fromJson(e)).toList();
  }
}
