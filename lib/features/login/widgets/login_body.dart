import 'package:flutter/material.dart';
import 'package:store_app/features/login/widgets/custom_textForm.dart';
import 'package:store_app/features/login/widgets/login_image.dart';

class LoginBody extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController passController;
  const LoginBody({
    super.key,
    required this.nameController,
    required this.passController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        LoginImage(),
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
        CustomTextForm(controller: nameController, text: "User name"),
        SizedBox(height: 10),
        CustomTextForm(controller: passController, text: 'Password'),
        SizedBox(height: 10),
        Align(alignment: Alignment.centerRight, child: Text("Forget Password")),
      ],
    );
  }
}
