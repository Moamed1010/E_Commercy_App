part of 'product_cubit.dart';

@immutable
abstract class ProductState {}
class ProductInitial extends ProductState {}
class ProductLoading extends ProductState {}
class ProductSuccess extends ProductState {
  final List<ProductEntity> products;
  ProductSuccess(this.products);
}
class ProductFailure extends ProductState {
  final String errMessage;
  ProductFailure(this.errMessage);
}

