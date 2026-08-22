import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/home/data/models/product_model.dart';
import 'package:store_app/features/home/data/repo/products_repository.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductsRepository productsRepository;

  ProductsCubit(this.productsRepository) : super(ProductsInitial());

  Future<void> getProducts() async {
    emit(ProductsLoading());

    final result = await productsRepository.getProducts();

    result.fold(
      (failure) => emit(ProductsFailure(message: failure)),
      (products) => emit(ProductsSuccess(products: products)),
    );
  }
}
