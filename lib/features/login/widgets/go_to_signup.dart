import 'package:flutter/material.dart';

class GoToSignup extends StatelessWidget {
  const GoToSignup({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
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
    );
  }
}
