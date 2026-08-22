import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  final Dio dio;

  AuthRepository(this.dio);

  Future<Either<String, Unit>> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        "https://dummyjson.com/auth/login",
        data: {"username": username, "password": password},
        options: Options(headers: {"Content-Type": "application/json"}),
      );

      if (response.statusCode == 200) {
        final accessToken = response.data["accessToken"];
        await _saveToken(accessToken);
        return const Right(unit);
      } else {
        return Left("Login is wrong");
      }
    } on DioException catch (e) {
      return Left(e.toString());
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<void> _saveToken(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", token);
      await prefs.setBool("login", true);
    } catch (e) {
      throw "فشل حفظ بيانات الجلسة";
    }
  }
}
