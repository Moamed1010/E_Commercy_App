import 'package:e_commercy/core/routing/app_router.dart';
import 'package:e_commercy/core/styles/app_color.dart';
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:e_commercy/core/widgets/custom_rich_text.dart';
import 'package:e_commercy/core/widgets/custom_textt_field.dart';
import 'package:e_commercy/core/widgets/loading_widet.dart';
import 'package:e_commercy/core/widgets/primary_button.dart';
import 'package:e_commercy/core/widgets/spacing_widget.dart';
import 'package:e_commercy/features/login_screen/presentation/manager/login_cubit/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

// ignore: must_be_immutable
class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController userName = TextEditingController();
  final TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.whiteColor,
        resizeToAvoidBottomInset: true,
        body: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Login Success", style: AppTextStyles.white16),
                  backgroundColor: Colors.green,
                ),
              );
              GoRouter.of(context).pushReplacementNamed(AppRouter.mainScreen);
            } else if (state is LoginFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Email or Password is wrong"),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            return Stack(
              children: [
                SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25.w),
                    child: Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const HeightSpace(55),
                          Text(
                            "Login to your account",
                            style: AppTextStyles.black32,
                          ),
                          const HeightSpace(8),
                          Text(
                            "It’s great to see you again.",
                            style: AppTextStyles.grey16,
                          ),
                          const HeightSpace(24),
                          Text('User Name', style: AppTextStyles.black16),
                          const HeightSpace(4),
                          CustomTextField(
                            controller: userName,
                            hintText: 'Enter your email address',
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your userName';
                              }
                              return null;
                            },
                          ),
                          const HeightSpace(16),
                          Text('Password', style: AppTextStyles.black16),
                          const HeightSpace(4),
                          CustomTextField(
                            controller: password,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your password';
                              }
                              return null;
                            },
                            hintText: "Enter your password",
                            isPassword: true,
                          ),
                          const HeightSpace(60),
                          PrimaryButton(
                            buttonHeight: 50.h,
                            buttonWidth: 325.w,
                            buttonText: "Sign in",
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                context.read<LoginCubit>().login(
                                  userName: userName.text,
                                  password: password.text,
                                );
                              }
                            },
                          ),

                          const HeightSpace(50),
                          Align(
                            alignment: Alignment.center,
                            child: CustomRichText(
                              onTap: () {
                                GoRouter.of(
                                  context,
                                ).pushNamed(AppRouter.signUpScreen);
                              },
                              text: 'Don’t have an account? ',
                              actionText: 'Join',
                            ),
                          ),
                          const HeightSpace(16),
                        ],
                      ),
                    ),
                  ),
                ),

                if (state is LoginLoading)
                  Container(
                    // ignore: deprecated_member_use
                    color: Colors.black.withOpacity(0.3),
                    height: double.infinity,
                    width: double.infinity,
                    child: const Center(child: LoadingWidet()),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
