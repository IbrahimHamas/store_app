import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/login/presentation/cubit/login_cubit.dart';
import 'package:store_app/features/login/presentation/cubit/login_state.dart';
import 'package:store_app/features/login/widgets/custom_button.dart';

class LoginButton extends StatelessWidget {
  final LoginStates state;
  final GlobalKey<FormState> loginFormkey;
  final TextEditingController nameController;
  final TextEditingController passController;
  const LoginButton({
    super.key,
    required this.state,
    required this.loginFormkey,
    required this.nameController,
    required this.passController,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: state is LoadingState
          ? Center(child: CircularProgressIndicator())
          : CustomButton(
              onPressed: () {
                if (loginFormkey.currentState!.validate()) {
                  context.read<LoginCubit>().login(
                    name: nameController.text.trim(),
                    password: passController.text.trim(),
                  );
                }
              },
              text: 'Login',
            ),
    );
  }
}
