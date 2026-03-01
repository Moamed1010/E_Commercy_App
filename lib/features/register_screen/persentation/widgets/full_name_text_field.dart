
import 'package:e_commercy/core/widgets/custom_textt_field.dart';
import 'package:flutter/material.dart';

class FullNameTextField extends StatelessWidget {
  const FullNameTextField({super.key, required this.fullNameController});

  final TextEditingController fullNameController;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: fullNameController,
      hintText: 'Enter your full name',
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your full Name';
        }
        return null;
      },
    );
  }
}
