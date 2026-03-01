// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:e_commercy/features/home_screen/domain/entity/product_entity.dart';
import 'package:e_commercy/features/home_screen/domain/use_case/get_all_product_use_case.dart';
import 'package:e_commercy/features/home_screen/domain/use_case/get_product_category_use_case.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final GetAllProductsUseCase getAllProductsUseCase;
  final GetProductCategoryUseCase getProductCategoryUseCase;

  ProductCubit(this.getAllProductsUseCase, this.getProductCategoryUseCase)
    : super(ProductInitial());

  Future<void> getAllProducts() async {
    emit(ProductLoading());
    final result = await getAllProductsUseCase.call();
    result.fold(
      (failure) => emit(ProductFailure(failure.errMessage)),
      (products) => emit(ProductSuccess(products)),
    );
  }

  Future<void> getProductsByCategory(String categoryName) async {
    emit(ProductLoading());
    final result = await getProductCategoryUseCase.call(categoryName);
    result.fold(
      (failure) => emit(ProductFailure(failure.errMessage)),
      (products) => emit(ProductSuccess(products)),
    );
  }
}
