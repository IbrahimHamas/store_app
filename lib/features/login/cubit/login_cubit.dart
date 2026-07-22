import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store_app/features/login/cubit/login_states.dart';

class LoginCubit extends Cubit<LoginStates> {
  final Dio dio;
  LoginCubit(this.dio) : super(InitialState());

  Future<void> login({required String name, required String password}) async {
    emit(LoadingState());

    try {
      final response = await dio.post(
        "https://dummyjson.com/auth/login",
        data: {"username": name, "password": password},
        options: Options(headers: {"Content-Type": "application/json"}),
      );

      if (response.statusCode == 200) {
        final resBody = response.data;

        String accessToken = resBody["accessToken"];
        SharedPreferences prefs = await SharedPreferences.getInstance();

        prefs.setString("token", accessToken);
        prefs.setBool("login", true);

        String getToken = prefs.getString("token")!;

        print("getToken: $getToken");

        emit(SuccessState());
      } else {
        emit(FailureState(message: "Login is wrong"));
      }
    } on DioException catch (e) {
      emit(
        FailureState(
          message: e.response?.data.toString() ?? e.message ?? "Unknown error",
        ),
      );
    } catch (e) {
      emit(FailureState(message: e.toString()));
    }
  }
}
