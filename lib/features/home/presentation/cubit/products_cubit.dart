import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:store_app/features/home/data/models/product_model.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final Dio dio;
  ProductsCubit({required this.dio}) : super(ProductsInitial());

  Future<void> getProducts() async {
    emit(ProductsLoading());

    try {
      final res = await dio.get("https://dummyjson.com/products");

      List data = res.data["products"];

      List<ProductModel> products = [];

      products.clear();

      products = data.map((e) => ProductModel.fromJson(e)).toList();
      emit(ProductsSuccess(products: products));
    } on DioException catch (e) {
      emit(ProductsFailure(message: e.toString()));
    } catch (e) {
      emit(ProductsFailure(message: e.toString()));
    }
  }
}
