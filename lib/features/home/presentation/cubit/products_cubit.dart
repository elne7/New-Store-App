import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/home/data/model/product_model.dart';
import 'package:store_app/features/home/presentation/cubit/products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this.dio) : super(ProductsInitial());

  final Dio dio;

  Future<void> getAllProducts() async {
    emit(ProductsLoading());
    try {
      final res = await dio.get('https://dummyjson.com/products');
      if (res.statusCode == 200) {
        final List<ProductModel> products = (res.data['products'] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList();
        emit(ProductsSuccess(products: products));
      } else {
        emit(ProductsFailure('Failed to load products'));
      }
    } catch (e) {
      emit(ProductsFailure(e.toString()));
    }
  }
}
