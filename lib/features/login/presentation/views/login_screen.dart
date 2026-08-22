import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/core/routing/routes.dart';
import 'package:store_app/features/home/presentation/pages/products_page.dart';
import 'package:store_app/features/login/data/repo/auth_repository.dart';
import 'package:store_app/features/login/presentation/cubit/login_cubit.dart';
import 'package:store_app/features/login/presentation/cubit/login_state.dart';
import 'package:store_app/features/login/widgets/custom_button.dart';
import 'package:store_app/features/login/widgets/custom_textForm.dart';
import 'package:store_app/features/login/widgets/go_to_signup.dart';
import 'package:store_app/features/login/widgets/login_body.dart';
import 'package:store_app/features/login/widgets/login_button.dart';
import 'package:store_app/features/login/widgets/login_image.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController nameController = TextEditingController();

  TextEditingController passController = TextEditingController();

  final loginFormKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameController.dispose();
    passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: BlocProvider(
        create: (context) => LoginCubit(AuthRepository(Dio())),
        child: BlocConsumer<LoginCubit, LoginStates>(
          listener: (context, state) {
            if (state is SuccessState) {
              Navigator.of(context).pushReplacementNamed(Routes.homePage);
            }
            if (state is FailureState) {
              ScaffoldMessenger.of(context)
                ..clearSnackBars()
                ..showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.red,
                    content: Text(state.message.toString()),
                  ),
                );
            }
          },
          builder: (context, state) {
            return Scaffold(
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Form(
                  key: loginFormKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LoginBody(
                        nameController: nameController,
                        passController: passController,
                      ),
                      SizedBox(height: 20),
                      LoginButton(
                        state: state,
                        loginFormkey: loginFormKey,
                        nameController: nameController,
                        passController: passController,
                      ),

                      SizedBox(height: 20),
                      GoToSignup(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
