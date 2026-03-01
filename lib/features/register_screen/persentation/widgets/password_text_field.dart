
import 'package:e_commercy/core/widgets/custom_textt_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/styles/app_color.dart';

class PasswordTextField extends StatelessWidget {
  const PasswordTextField({
    super.key,
    required this.passwordController,
    required this.confirmPasswordController,
  });

  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      isPassword: true,
      controller: passwordController, // Corrected controller
      hintText: 'Enter your Password',
      suffixIcon: Icon(
        Icons.visibility_off_sharp,
        size: 24.sp,
        color: AppColor.greyColor,
      ),
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter your password';
        }
        if (value != confirmPasswordController.text) {
          return 'password doesn\'t match ';
        }
        return null;
      },
    );
  }
}