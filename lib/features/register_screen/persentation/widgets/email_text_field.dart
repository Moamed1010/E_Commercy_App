import 'package:e_commercy/core/widgets/custom_textt_field.dart';
import 'package:flutter/material.dart';

class EmailTextField extends StatelessWidget {
  const EmailTextField({super.key, required this.userNameController});

  final TextEditingController userNameController;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: userNameController,
      hintText: 'Enter your email address',
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your email address';
        }
        return null;
      },
    );
  }
}