import 'package:store_app/features/home/data/model/product_model.dart';

abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsSuccess extends ProductsState {
  final List<ProductModel> products;

  ProductsSuccess({required this.products});
}

class ProductsFailure extends ProductsState {
  final String errMessage;

  ProductsFailure(this.errMessage);
}
