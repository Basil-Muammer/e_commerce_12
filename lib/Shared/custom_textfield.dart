// ignore_for_file: use_super_parameters, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final String hintTexttt;
  final bool ispassword;
  final TextInputType textInputTypeee;
  final TextEditingController? controller;

  MyTextField({
    Key? key,
    required this.textInputTypeee,
    required this.hintTexttt,
    required this.ispassword,
    this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: textInputTypeee,
      obscureText: ispassword,
      decoration: InputDecoration(
        hintText: hintTexttt,
        // To delete borders
        enabledBorder: OutlineInputBorder(
          borderSide: Divider.createBorderSide(context),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        // fillColor: Colors.red,
        filled: true,
        contentPadding: EdgeInsets.all(8),
      ),
    );
  }
}