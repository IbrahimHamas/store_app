import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:store_app/features/home/data/models/product_model.dart';

class ProductsRepository {
  final Dio dio;

  ProductsRepository(this.dio);

  Future<Either<String, List<ProductModel>>> getProducts() async {
    try {
      final res = await dio.get("https://dummyjson.com/products");

      List data = res.data["products"];

      List<ProductModel> products = [];

      products.clear();

      products = data.map((e) => ProductModel.fromJson(e)).toList();

      return Right(products);
    } on DioException catch (e) {
      return Left(e.message.toString());
    } catch (e) {
      return Left(e.toString());
    }
  }
}
