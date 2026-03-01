
import 'package:e_commercy/core/styles/app_color.dart';
import 'package:e_commercy/core/widgets/custom_textt_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ConfirmPasswordTextField extends StatelessWidget {
  const ConfirmPasswordTextField({
    super.key,
    required this.confirmPasswordController,
    required this.passwordController,
  });

  final TextEditingController confirmPasswordController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      isPassword: true,
      controller: confirmPasswordController,
      hintText: 'Confirm your password',
      suffixIcon: Icon(
        Icons.visibility_off_sharp,
        size: 24.sp,
        color: AppColor.greyColor,
      ),
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please confirm your password';
        }
        if (value != passwordController.text) {
          return 'password do\'t match';
        }
        return null;
      },
    );
  }
}



