import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:e_commercy/core/widgets/custom_textt_field.dart';
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../core/routing/app_router.dart';
import '../../core/styles/app_color.dart';
import '../../core/widgets/custom_rich_text.dart';
import '../../core/widgets/primary_button.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final GlobalKey<FormState> formKey = GlobalKey();

  // Controllers
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.w),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const HeightSpace(55),
                  Text('Create an account', style: AppTextStyles.black32),
                  const HeightSpace(8),
                  Text(
                    'Let’s create your account.',
                    style: AppTextStyles.grey16,
                  ),
                  const HeightSpace(24),

                  // Full Name
                  Text('Full Name', style: AppTextStyles.black16),
                  const HeightSpace(4),
                  CustomTextField(
                    controller: fullNameController,
                    hintText: 'Enter your full name',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your full Name';
                      }
                      return null;
                    },
                  ),
                  const HeightSpace(16),

                  // User Name
                  Text('User Name', style: AppTextStyles.black16),
                  const HeightSpace(4),
                  CustomTextField(
                    controller: userNameController, // Corrected controller
                    hintText: 'Enter your email address',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email address';
                      }
                      return null;
                    },
                  ),
                  const HeightSpace(16),

                  // Password
                  Text('Password', style: AppTextStyles.black16),
                  const HeightSpace(4),
                  CustomTextField(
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
                  ),
                  const HeightSpace(16),

                  // Confirm Password
                  Text('Confirm Password', style: AppTextStyles.black16),
                  const HeightSpace(4),
                  CustomTextField(
                    isPassword: true,
                    controller:
                        confirmPasswordController, // Corrected controller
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
                  ),
                  const HeightSpace(42),

                  // Register Button
                  PrimaryButton(
                    buttonHeight: 50.h,
                    buttonWidth: 325.w,
                    buttonText: "Create Account",
                    onPressed: () {
                      if (formKey.currentState!.validate()) {}
                    },
                  ),

                  const HeightSpace(24), // Reasonable spacing
                  // Login Link
                  Align(
                    // Keeps text centered
                    alignment: Alignment.center,
                    child: CustomRichText(
                      onTap: () {
                        GoRouter.of(context).pushNamed(AppRouter.loginScreen);
                      },
                      text: 'Already have an account? ',
                      actionText: 'Log In',
                    ),
                  ),

                  const HeightSpace(30), // Bottom padding for safety
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
