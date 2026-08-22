import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/home/data/repo/products_repository.dart';
import 'package:store_app/features/home/presentation/cubit/products_cubit.dart';
import 'package:store_app/features/home/presentation/widgets/product_item.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Products",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocProvider(
        create: (context) =>
            ProductsCubit(ProductsRepository(Dio()))..getProducts(),
        child: BlocBuilder<ProductsCubit, ProductsState>(
          builder: (context, state) {
            if (state is ProductsLoading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is ProductsFailure) {
              return Center(
                child: Text(
                  state.message,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              );
            }
            if (state is ProductsSuccess) {
              return SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: GridView.builder(
                    itemCount: state.products.length,
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 220,
                      mainAxisSpacing: 15,
                      crossAxisSpacing: 15,
                      childAspectRatio: 0.55,
                    ),
                    itemBuilder: (BuildContext context, int index) {
                      final product = state.products[index];
                      return ProductItem(product: product);
                    },
                  ),
                ),
              );
            }

            return SizedBox();
          },
        ),
      ),
    );
  }
}
