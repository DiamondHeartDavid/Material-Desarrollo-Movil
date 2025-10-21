import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String placeHolder;
  final TextEditingController?  cnt;
  final bool isPassword;
  final TextInputType typeKeyB;

  const CustomTextField(
    {super.key,
      required this.placeHolder,
      this.cnt,
      this.isPassword = false,
      this.typeKeyB = TextInputType.text
    
    });

  @override
  Widget build(BuildContext context) {
    return TextField(
        controller: cnt,
        obscureText: isPassword,
        keyboardType:  typeKeyB,
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: placeHolder
        ),
    );
  }
}