import 'package:e_commercy/core/styles/app_color.dart';
import 'package:e_commercy/core/widgets/loading_widet.dart';
import 'package:e_commercy/features/register_screen/persentation/manger/register_cubit.dart';
import 'package:e_commercy/features/register_screen/persentation/manger/register_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/widgets/custom_rich_text.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/spacing_widget.dart';
import 'widgets/confirm_password_text_field.dart';
import 'widgets/email_text_field.dart';
import 'widgets/full_name_text_field.dart';
import 'widgets/password_text_field.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final GlobalKey<FormState> formKey = GlobalKey();

  // Controllers
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: AppColor.whiteColor,
        body: BlocConsumer<RegisterCubit, RegisterState>(
          listener: (context, state) {
            if (state is RegisterSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Account Created Successfully! Please Login."),
                  backgroundColor: Colors.green,
                ),
              );

              context.goNamed(AppRouter.loginScreen);
            } else if (state is RegisterFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errMessage),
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
                            'Create an account',
                            style: AppTextStyles.black32,
                          ),
                          const HeightSpace(8),
                          Text(
                            'Let’s create your account.',
                            style: AppTextStyles.grey16,
                          ),
                          const HeightSpace(24),

                          Text(
                            'Full Name / Username',
                            style: AppTextStyles.black16,
                          ),
                          const HeightSpace(4),
                          FullNameTextField(
                            fullNameController: fullNameController,
                          ),
                          const HeightSpace(16),

                          Text('Email', style: AppTextStyles.black16),
                          const HeightSpace(4),

                          EmailTextField(userNameController: emailController),
                          const HeightSpace(16),

                          // Password
                          Text('Password', style: AppTextStyles.black16),
                          const HeightSpace(4),
                          PasswordTextField(
                            passwordController: passwordController,
                            confirmPasswordController:
                                confirmPasswordController,
                          ),
                          const HeightSpace(16),

                          Text(
                            'Confirm Password',
                            style: AppTextStyles.black16,
                          ),
                          const HeightSpace(4),
                          ConfirmPasswordTextField(
                            confirmPasswordController:
                                confirmPasswordController,
                            passwordController: passwordController,
                          ),
                          const HeightSpace(42),

                          PrimaryButton(
                            buttonHeight: 50.h,
                            buttonWidth: 325.w,
                            buttonText: "Create Account",
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                context.read<RegisterCubit>().register(
                                  username: fullNameController.text,
                                  email: emailController.text,
                                  password: passwordController.text,
                                );
                              }
                            },
                          ),

                          const HeightSpace(24),

                          Align(
                            alignment: Alignment.center,
                            child: CustomRichText(
                              onTap: () {
                                GoRouter.of(
                                  context,
                                ).pushNamed(AppRouter.loginScreen);
                              },
                              text: 'Already have an account? ',
                              actionText: 'Log In',
                            ),
                          ),

                          const HeightSpace(30),
                        ],
                      ),
                    ),
                  ),
                ),

                if (state is RegisterLoading)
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
