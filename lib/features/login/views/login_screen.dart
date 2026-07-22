import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/core/routing/routes.dart';
import 'package:store_app/features/home/presentation/pages/products_page.dart';
import 'package:store_app/features/login/cubit/login_cubit.dart';
import 'package:store_app/features/login/cubit/login_states.dart';
import 'package:store_app/features/login/widgets/custom_button.dart';
import 'package:store_app/features/login/widgets/custom_textForm.dart';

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
        create: (context) => LoginCubit(Dio()),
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
                      SizedBox(
                        width: 100,
                        height: 100,
                        child: Image.asset("assets/images/store.png"),
                      ),
                      SizedBox(height: 15),
                      Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.deepPurple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 20),
                      CustomTextForm(
                        controller: nameController,
                        text: "User name",
                      ),
                      SizedBox(height: 10),
                      CustomTextForm(
                        controller: passController,
                        text: 'Password',
                      ),
                      SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text("Forget Password"),
                      ),
                      SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child: state is LoadingState
                            ? Center(child: CircularProgressIndicator())
                            : CustomButton(
                                onPressed: () {
                                  if (loginFormKey.currentState!.validate()) {
                                    context.read<LoginCubit>().login(
                                      name: nameController.text.trim(),
                                      password: passController.text.trim(),
                                    );
                                  }
                                },
                                text: 'Login',
                              ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Text("Do not you have an account?"),
                          SizedBox(width: 5),
                          Text(
                            "SignUp",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple,
                            ),
                          ),
                        ],
                      ),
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
