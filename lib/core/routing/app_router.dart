import 'package:flutter/material.dart';
import 'package:store_app/core/routing/routes.dart';
import 'package:store_app/features/home/presentation/pages/products_page.dart';
import 'package:store_app/features/login/presentation/views/login_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.loginPage:
        return MaterialPageRoute(builder: (_) => LoginScreen());

      case Routes.homePage:
        return MaterialPageRoute(builder: (_) => ProductsPage());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text("No found page"))),
        );
    }
  }
}
